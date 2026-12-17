Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797523925;
	b=M41xOC6yGLp2V616PVI4FWT8QxRX0FfjGTILdRLRekp24WdOWpPKmTmh5CUzOwkBnrNY
	 orauEuD8NP7kLXSqCKzRp0Z7Q/Cxra5F3/5+NccFmJriK1NqZ04+rkBbummuQ0CSbpAs6
	 tBEZVXYtR+se1uuxiTgiOYZ/+c/ui8VtqWAe+nZFmJo9ELVzf7QiJPUQScIuE1S+8rgkX
	 FnchNYn87XwqzpvC2SUNp1KfuRSy+cmRtEkbk/JjNvUW1O8yLzVJhaYgyieWkQhNE5JGj
	 jmpBuZNod1hwhW4REEBAqZZN1q96F23DeyL0nL7xqVel/kPDZGVTxvFRy4tdSPJI7yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
	b=j2PqaedziQszwRyMPgYVbhdwX4jqFSegIQMBQp4IpGAGEUIiU/FLLevPEh2ncYvgT5Eh
	 rvzmc3ickP4S/MYNBI8A8hi7sPf1cU/JQTugFKPHXFGRAR7kJlztB5EHtrLYzZ88MemMt
	 gMwcVJ7UrYlvmU6LtpRdNV0Na8ptLZW5mbD47ZgBUlRY/n6R4CwKgfcf9RqRaC20F6fES
	 BrRmJrvp5m9/e7oHql5QKyxudtUhA3m5s8JJ0zza70GzYjhNXYyXMP17KY7uubRHoIiJ8
	 TGwQRo8ed3oDKhDw3ng6pYaYRka+M6+UYuldhJ9iSqx+xp+xproy2rpcoLuMUFFFBWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qCYKHIaC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80E1606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 16:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qCYKHIaC
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92446832f5cso7353496d6.3
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 08:12:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523924; cv=none;
        d=google.com; s=arc-20260327;
        b=CFgFp64BrgqG4crxIiIS/W406MSGf7ruoKVVydKWwYEi3TYo7XkyLFv6/LTGKAHLAw
         4nMIdnNhGSX1udywUyEojLMPnfPFkm8P4Lq8ckhhiyjq84zVQ6nfeKEL4ze4LcoQjv8Z
         hAbRjkV0AXhI1zSSOJeit03pS0XWHZfw6QtCg0Zlta4zKQf4VR7B2z0vw9Bcytf13AtQ
         zK9z3Y2QDgC7YhUrMOL9YV9LbHC3MCj+ixOmtWVVAxi3KdNi5k4XD4gHdcLrlRqV922S
         DQgtdCFbaSNnFmcIv0QJQ5Fj69FZtt4O/YXvXBU52q2lTceRHZqXYqeae//zZwnYNNwC
         YyFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        fh=zjKxr4REtx7HJPp8BECh33puVQ4AigZTEBj1c/Tp9tE=;
        b=K79wkMsDHuthE/izFrmCzel0ty6KzEF6yvnQINzG2bSmchtu6EKEA0bdkWs1P35xYn
         aTWjGOk74wa/CJeNRK6VjPcaOFjwMOnPyZBLzNmQONNLNoIg5ucvMZfc786u/+fcBstc
         OykvQF3JySb2ebjiAW/PE+yA9qgnp2nZJeU6iHJ2X2EGeq9+6tg6U8iiZ3rUJcoHLR9e
         7U1Dk110x+fM5SVxdnXGx1AY34JZ4ba699Cv1JxvOi/ZNoRmEpLG079f468noNOW0K+l
         SFs4fw9DMb6bqjSiL1R5CPLtmgc7IyuAzBmEtz7epz2Dop0kHyR/Vdj5asEaYI0fplPT
         M8ZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523924; x=1798128724; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=qCYKHIaCwfSbGUnSFkYCzsiGkhDCOkwMOcd8KwurQ900oVJMLQ2uTGdldYWsIbznpt
         rmVEfOMgydiiZvlz8BKBSBJB00KKqRxLWEVG/b0W3anITQdQVL2Fa1SHK7clRmTlspSw
         ck0CMI6Z56HgfUAMBDsgGs3sXBqlpcSea6snGrqlT1pjgfqqlwalhy+qCMGTP4WmlBIA
         sPrhN/voQLunbOXh+PH0D9JZfGnPpze4g1F8QpdkpEYt85XDtcuPxDcpXriss79X87xG
         t2XrFSKw+JDy5IA6r//H1r4pQnnACths77WQW+hzydZoWnuTQ1Pk2xXxMQ904RiiIrWB
         2Weg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523924; x=1798128724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=neT5cezVRUtm3C3LNzfPmxY2Mnwyay2PfcU/+nMmFFIuAnxlcCfVojQnHL3mCSJ3Es
         EWgLB+OCKpzzw40uADR659ij9hbOe2iu4RoE1jtwbz5+vsDOP1fnQ3mtGjUAAdVaMKwl
         aluykDy2oHf9LKhwXN5dbzT1ZturjLztbaIp8uqdih5GtH1q2RmnS85alAoYLClNvKhD
         xhZX2I5Ai18bs8SyLIu1UgMtQGPgPCG+6K40gmXsH4PDAs8Hp66aymVy7J+LUwvlrghS
         aScmTn7N2LvB34ski1Ps4T6ld6KDFv/5a46Nfy0eu7gitvoLquotSh5gcYAGS6T4HKYS
         Fkyw==
X-Forwarded-Encrypted: i=1; AL+hErFvYejrEcxXwNK03hJPxffTDrVIyuGz2FlY86CwoYoJiyviyBNnQmCwG8W8S9XmfZs7CnUakw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEGevjTCx6DjaincZj/1JY/CShhqwVClVvPqZSvlliLrYh2lkyp
	Mrz7ADoBId7pYhvrFn7ePD9LtHEHH5cmPIHeRLHAzxo8uQeaQzFGPRv8qgxTWzeNumHFDNmeUjd
	H7e3wyfDv1lsQLcbLOciceqeWxkKOazh2NHv3tbyo
X-Gm-Gg: AZFdTZdcOO3uzzI16FLbjXI9HKoRrs9JWrAHZ9uZyOfowIW862w5lbUu2daLIWZXwws
	dJ2lKKKFJaXAgAejPTZ2OV/hsPWNztVr+nD3i1WZaHBwp8K0o+16XhfeMRnX+PmiuqXuPibujeI
	ycUmnzEcd+V54RavHgW9pOvzAO6QjbWhM7F4suiPRe9SNrE/A1xKRUPMCuph0IzpbM+gF+/d2NH
	mtU2NfEFYyC7gO5cif8/6q6sws+EZILBqhw5ISb5Wm3OKBj2r8bwQeZiIAf2WKyvjWHPK2J/mdP
	GZKE5QAa2SL3IHuhNUFls/dKP/1F4h5L9hkTSnYdm9uAm1CAwZ/RM5E+jNVudZhvCAsLBJHdQXT
	ufXFgfNhGjnkDXE8ybiMflc2rvlq5RULldFUxvmKR7pkhKrqwk59Fz5vqKK96Xj80kstolTZgPx
	QD8afQOK02tLY=
X-Received: by 2002:a05:6214:428f:b0:923:eb8e:ac27 with SMTP id
 6a1803df08f44-92453389733mr41643716d6.39.1797523922802; Thu, 17 Dec 2026
 08:12:02 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:12:01 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <ayPy3eSzEWcAfZCw@kernel.org>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org> <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
 <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org> <ayPy3eSzEWcAfZCw@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:12:01 -0800
X-Gm-Features: Aa3M54opDRC95X4m46Y5cQ1Nuqcy0vYuIrCiwbZRyFAjv-6gCADK-FxxbpGg9cU
Message-ID: <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's cgroups
To: Mike Rapoport <rppt@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hongfu Li <hongfu.li@linux.dev>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, "Gregory Price (Meta)" <gourry@gourry.net>, 
	Dave Airlie <airlied@redhat.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>, 
	Luca Boccassi <luca.boccassi@gmail.com>, jackyli@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Mike Rapoport <rppt@kernel.org> writes:

> On Thu, Dec 17, 2026 at 10:33:28AM +0100, David Hildenbrand (Arm) wrote:
>> On 12/17/26 09:36, Hongfu Li wrote:
>> >
>> > =E5=9C=A8 12/17/26 16:05, David Hildenbrand (Arm) =E5=86=99=E9=81=93:
>> >> On 12/15/26 11:29, Hongfu Li wrote:
>> >>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>> >>> IOAS has no iommu_domain attached. An IOAS that only serves emulated=
-IOMMU
>> >>> devices, such as an mdev, has no such domain, so the first access ca=
n come
>> >>> from a kernel thread instead, for example vfio_dma_rw() in the i915 =
GVT-g
>> >>> worker.
>> >>>
>> >>> memfd_alloc_folio() then allocates the missing folios, and the huget=
lb
>> >>> reservation and folio charges resolve their target cgroups from
>> >>> current->mm. For a kernel thread current->mm is NULL, so the memcg c=
harge
>> >>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker=
's own
>> >>> hugetlb cgroup (usually root), instead of the mapping owner's cgroup=
s. A
>> >>> process confined to a hugetlb or memory cgroup can then bypass
>> >>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>> >>>
>> >>> The series makes the folio charges use the mm that owns the mapping:
>> >> Is that only a hugetlb problem or also an ordinary memfd->shmem probl=
em?
>> >
>> > It is also an ordinary shmem memfd problem. Patch 1 handles the hugetl=
b
>> > case, and patch 2 handles the shmem memfd case.
>>
>> Ah, I missed that piece, thanks.
>>
>> >
>> >> Charging to the owner is just like what we do during ordinary GUP, ri=
ght?
>> >
>> > Yes, charging to the owner is what ordinary GUP/faults do: when a
>> > fault or GUP faults in a page for an mm, the charge is resolved from t=
hat
>> > mm (vma->vm_mm / mm->owner), not from the task that triggers it.
>> >
>> > The memfd folios are populated without going through a VMA fault, so t=
he
>> > series uses the mapping owner's mm recorded in iopt_pages->source_mm:
>> > patch 1 passes it down for the hugetlb charge, and patch 2 sets the ac=
tive
>> > memcg to the memcg of its owner for the shmem charge.
>>
>> Ok, so the general idea of not charging the caller makes sense to me.
>>
>> ... but passing in an MM to memfd_pin_folios for charging purposes? That=
 looks a
>> bit odd to me. Why not pass in a memcg?
>>
>> But I also wonder: shouldn't we have a different mechanism to set/rememb=
er who
>> the memcg of a memfd is?
>
> It gets even more interested if memfd is sent with SCM_RIGHTS. The memcg
> charge remains behind which is an issue for systemd's fdstore AFAIU.
> Adding Luca as well.
>

+1 Google does have this issue too, in the context of guest_memfd (or
guest memory in general).

>> I have the faint recollection that this was raised before by Ackerley re=
garding
>> guest_memfd. Let me CC him if he remembers what I have in mind.
>>

Yes, thanks for reaching out! Jacky and I raised a subset of this
issue.

=3D=3D How we had this issue with guest_memfd

* guest_memfd is used for guest (VM) memory
* We want allocations to be charged to the guest's memcg instead of the
  VMM's memcg
* We initially did the allocations in thread configured with the guest
  memcg, only to find that it still gets charged to the thread group
  leader's memcg (in our case the VMM's memcg)
* Why: all threads share the same mm, filemap_get_folio() charges
  current->mm's memcg, which is the VMM's memcg

=3D=3D Why I think this issue exists

I agree with David, I think memfd_pin_folios()'s oddness begins with
mem_cgroup_charge(), which accepts mm instead of the memcg directly.

This nudges callers to make allocations in the entire thread group to go
to the thread leader's memcg. filemap_get_folio() also got nudged to do
charge to the thread leader's memcg. guest_memfd uses
filemap_get_folio() so gmem also charges the thread leader's memcg.

set_active_memcg() could be a workaround but that seems awkward.
(Looking at get_mem_cgroup_from_mm(), maybe the part that considers the
active memcg should be refactored out of get_mem_cgroup_from_mm().)

For shmem, is charging the thread leader and ignoring the configured
memcg a bug or feature? Now that shmem has already been charging the
thread leader, is changing that okay or is it a userspace breaking
change?

=3D=3D Sending fds is a problem for us too

We have exactly the issue wrt sent fds that Mike raised. Continuing the
scenario from above, we always want the guest to be charged for the
allocations even if the other process (a little like virtio-vsock),
touches the memory first.

I think for IOMMU_IOAS_MAP_FILE it is a bit more obvious that the file
being mapped by IOMMU_IOAS_MAP_FILE doesn't really belong to the
mapper. When the fd is sent, it isn't that clear to the kernel who the
owner is.

=3D=3D Fixing this...

I would prefer all fds (memfd, tmpfs, HugeTLB, guest_memfd, etc), to
have the same way to handle this charging.

Jacky (IIRC) had the idea of storing the memcg at fd creation time.

When this was discussed at the guest_memfd biweekly, David raised the
issue that if we were to track the memcg, there will be extra complexity
since coming from memcg offlining.

>> --
>> Cheers,
>>
>> David
>
> --
> Sincerely yours,
> Mike.

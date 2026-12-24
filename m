Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798107631;
	b=csaDoyyvJFq8AQeGJgd//QDgBUdUqhAKdmVoFiKo0+yQoaDFWeJEG0pmgI/dxehX9HpR
	 btKtI5s3/Bj+ppIf0gsSiwFUK7n/MHvKbhq1KRvEFJhcnJLSj3tPTwvv5nVM/fjt2iu6u
	 zv01smKgyySbKaDBoiXW2p0Qguo1Z5j0Fkdqi0nL2uJTSh9h8XfnUTNX5k3QiFcx1M/hp
	 wXaKDF3iTmiXLYm7+k4NWPUZNYVZA56iVNniU9KcnGUPSJ4o+xGIGMieCzuWg08phsAvZ
	 NmW3e7K1R7K6dW3moHZm+e4sBR5sDc2axwCQldFy/CRRb+Br0ebUndV2kTkBdl/gFOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=P132KJkm5588c5oEVx/6KAnr63JgcTezwdJv/tJUyNE=;
	b=lddS+nlHSIYUh4CkVxm6dAUIteK+xh7TB8UwTQAwFjiHJQtf8onlfjQX5gPE01ukFpYo
	 FLyjGZUlleDcVmmCIA9uE2BBEfqH9FdF07Iy8gLw7IT3NTfoMfo0J3H/V6mSMnB6IySF8
	 WwN3T1qJcgLxBugaVG7gP1/ghf+UVfu/xKb3v2dY9bPGA47CNDwHNS6VjRrWqoI6wgCIF
	 xhdpjFqmF5kk1bMwOjnR8Hw+VzbWDgcblT0NBxUeVxAsV2N/CYSjOUK4PzB4aGWeVhrZp
	 juJ2GYD6Dr0EQsbeUMn00IDaMZplfcOVR/nqCi7z1iCT6f944mc7iR8nn/JthwlLYrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSlHUQTl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05396606A31F
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 10:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05396606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSlHUQTl
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3797173c88.1
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 02:20:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798107630; cv=none;
        d=google.com; s=arc-20260327;
        b=ij2u7rBRm4iCsKDjsTvQgoPObi7ITQlLUxLPewFxOSi12n4p0ob7jLh49UM7AcoWjr
         go+ZBfpufiQDy5/oeRUaiItFVxydZ6tIevx4FyeyO2s5r7bKRbSLGzXb5kVPzGMbEP35
         MKYKKWCg5IBjpKaCYkw/2ukxDp5Yd4L+eN88+3O0N7TtC8k+NChPNmFzmuF+zpqd6tbW
         h6nKFHfzh1aPDrTYxLFC3ctxomDhyL1bTciVvtKa6WTuQ2HPw5IPoGjy2Ifr/tpbEbxP
         1OSi3U0VIj5oAu8tCF+otXD2DDTh5PVzhwi70lx3SmwQnfeDQzPpopq4AHeVJB/AAZ3O
         NKaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=P132KJkm5588c5oEVx/6KAnr63JgcTezwdJv/tJUyNE=;
        fh=VvM/1GcE0SliLPnGxiqpuH9OumAfbtieSc6B5Ed9NLs=;
        b=PgDQJgEvlphbN72UPI9j80+YOzHHvFg07f6PMSKMjbicMYwGVOwHOT1R7ZDpH+K0fG
         8ItylF29BXJO++Yn7MEU3R7/b0/rbXg5zqCkdOXJBlAROKR/fzzzxi9sG3X4AwU4EYrl
         FPR6Ewfqcd8eGg9mdiSv4gMJd8FE/Di2ZGh+XJVSiCNnaOPMP08nrUG0oZ4BpYBrDFlJ
         4Sf3U9J6s0Nx5uhnRfzmxpNw8NbiTSpkwh6X0IKiC5Tp8Cr5cq9OeGmiu0r/ztSRlhhZ
         9AsW0nQvxVBTfzBVpnpY3EsAdUXqTxOsWvYIpD7wXtMFwUN9ChGzemKPeYUy57NluKCL
         eWeA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798107630; x=1798712430; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P132KJkm5588c5oEVx/6KAnr63JgcTezwdJv/tJUyNE=;
        b=NSlHUQTlqPdjSdus+y3CZf2XV4ad54cQlfhOQYhdN7C4LLfipIBF4LYduZRTXT7ekS
         Rg8NIh40luQur3aUg1qBuqG/om7k34jTt13WMx264oLsfOXx+spKEs+l0DRtHl2kLY4C
         C7ugzgf5plsqopJVYh5kA0e2hRwPuHWBbyKoSnln5pBZ8eiw89EqHnvQDqC1g7DW642t
         cyFNfO9uAot/0j2vao5Wpbpso4ez901mQR5R0dxr2UidUNCQCp990/Ml+0ew9PAQmDAH
         DnaTliS9Jt/R3R5xinqF5Br+MQwohjTOhM9+p8MLN828uYDsoa+CzMp66Z8E5lRwPjaU
         ueLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107630; x=1798712430;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P132KJkm5588c5oEVx/6KAnr63JgcTezwdJv/tJUyNE=;
        b=fqhHS1A0BU/a8ZXNp77M3Q+kcZ/Bzf/via05JXhrQ8Q3gzkaYCfcurIZTLv5BBwf9l
         Zrr1FOmwNJj2ekZckZ2s6yx2JcTPRWrAPh/wm8q97OzILiPcSdJwXJTo4eR+HIbNIjQQ
         iRa8b/Osy3V3CRlRg1EM8wkvoUWAobRVEDd1jkGbDNjjWJoGVBmr4YTuy5iPaDPLxIkj
         QozRS+X52/GZnpvWOi2VMrnBBCOUsAQeh8GYRj6zEVhrqr9b907M+4pf976vqH08mv5C
         IgFgelTkcd4hTtZHafQbWaSviUs0oSp/0GGruDJClmkgyu4pmYG1hFVOKSbZ39gTMIFK
         t/pA==
X-Gm-Message-State: AB4q+uFbhRgPhQLnkZaYa7glZKdyG0+7vF9Uhgq9UuJD7rQEPIdOi0Mo
	82P6IlIRg89O141qB5lm9IyjZF0Ry+Ia3NWOKq1Xn1cgdLwc/pP4i52Q71OFL8cgGYjlueHPDk7
	RsNqwV2TgS4xAhNz3VYSsS9WY7Vp2cC8CZt7DuqU=
X-Gm-Gg: AZFdTZevvokYV4pp+BZtaQobvcN6cA6dBRPpONFlZbIqoWY7JUeN1vOtl0hP/m+/7Lg
	9+KA2jQsax64nlHpWpaoQKFBId7nA/lkXKC3KgtWugMAvUWhCsZBCA0U3WE9N4CAzs07pX9t9cG
	gEiSfdF64VETSKnZfNR4AK4G1PxgkDIlVAk9ffGlEHYhcIjQ0HIxXr1wvUv7u/1rr/ZNdF3fqIJ
	CHy6Q9GoynxY1xlvjis4jAKlL2Yj7PvBqXaUCFsVhC8VjtqCFQw1Pa1So0oUQeQZStmwki69yfu
	uACQT0mXyOWsK0S648a2mmSuA+E0mY7edV+9xb8KZBAoYZxCSngarGiGRv5Jz2BsaEauKJ7AbDa
	1R04i0C3TUyShSp8X54eiLq7TJqX4ui5D9oxSsIxZRcbq8oEg2Xa9i1SSwICmxoKeGZOgS6y/Rz
	Q7EfLYmPYSWZ0RkR6F4C5N0aSW4N2zzhNSQbfnuZpn+He+YwDJ/1snM1b85GXVGUnWbSleWI0GW
	m2DLms7Jg8LKS8=
X-Received: by 2002:a05:701a:cb94:20b0:1b6:21d7:4140 with SMTP id
 a92af1059eb24-1c9b893cfadmr7513768c88.28.1798107629869; Thu, 24 Dec 2026
 02:20:29 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Justin Mascarenhas <jmascarenhas1998@gmail.com>
Date: Thu, 24 Dec 2026 04:19:54 -0600
X-Gm-Features: Aa3M54odpotAXU5r58GeuyOwDO3ZtH7Dah5xGe96x5IffpptUk0RzBGjDCJ1_tE
Message-ID: <CAP0n5wBmJDXQZNYZvJJLW=7Mgr+zWLhZ5dMeF8shCoajjgJEoA@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] iommu/amd: IVMD handling cleanup and ivmd= boot override
To: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[Sent to the lists only: they rejected my earlier mails as HTML, but
the people on Cc already received them.]

On Tue, 17 Nov 2026, Sairaj Kodilkar wrote:
> [PATCH v4 0/3] iommu/amd: IVMD handling cleanup and ivmd= boot override

Hi,

I tested v4 on an ASUS ROG Zephyrus G14 GA403UV. It fixes VFIO
passthrough of the discrete GPU, which is refused without the series.

Hardware:
  ASUS GA403UV, BIOS GA403UV.311 (06/09/2025)
  AMD Ryzen 9 8945HS
  01:00.0 NVIDIA AD107M, RTX 4060 Laptop [10de:28e0]
  01:00.1 NVIDIA AD107 HD Audio [10de:22be]
  Both functions are alone in their IOMMU group.

Without the series (Fedora 7.3.3-200.fc44):
  The firmware's IVMD range is reported as "direct" for every group:
    0x0000000097d32000 0x0000000097d33fff direct
  QEMU fails to set the group container with -EINVAL, and the kernel
  logs:
    vfio-pci 0000:01:00.0: Firmware has requested this device have a
    1:1 IOMMU mapping, rejecting configuring the device without a 1:1
    mapping. Contact your platform vendor.

With the series (applied cleanly with git am on vanilla 7.3.3):
  The same range is now reported as "reserved" for every group:
    0x0000000097d32000 0x0000000097d33fff reserved
  A Windows 11 Pro guest (QEMU 10.2.2) starts with both functions
  assigned. The NVIDIA 621.47 driver loads without errors, nvidia-smi
  sees the GPU, and the guest desktop renders on it.
  I started and shut down the guest ten times over three host boots,
  and the GPU was handed over to the guest every time. The first two
  boots used a reduced config, the third the full Fedora config with
  Rust disabled.

One observation: in the first of those boots, three guest shutdowns
logged IO_PAGE_FAULT events for the GPU, for example:
    vfio-pci 0000:01:00.0: AMD-Vi: Event logged [IO_PAGE_FAULT
    domain=0x0021 address=0x3808008ad604 flags=0x0020]
The addresses are not in the IVMD range. In those runs the guest also
had an ivshmem device, backed by the out-of-tree kvmfr module (Looking
Glass). The two earlier shutdowns without it logged no faults, and
neither did the five later shutdowns with it, so this may be unrelated
to the series.

I did not test host suspend/resume or the GPU's physical outputs.

A similar report for the GA403UI (v2 of this series) is here:
  https://bugzilla.redhat.com/show_bug.cgi?id=2559096

I can provide full logs or test further versions on this machine.

Tested-by: Justin Mascarenhas <jmascarenhas1998@gmail.com>

Thanks,
Justin

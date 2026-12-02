Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172172;
	b=s5hXEhf0D9Q4K8WTd+t+b/xtD+Yps9ye6HJ2zpGzc3avYW0AMnUs7enOzkGAczQt1YIM
	 vDtVnDjTu/pp3UBYVaZdp2hAd0+4koNbLbQA2ZiugiaxoZ9g97y7uHXzy/vo06xYf90NR
	 p+OP5Z8kd2qxLwA6pgIDOXeVh/kFMa9GOYf/ntbhy9VieqsBo4ZpB3XDedD0Rrq9Net6R
	 E/Kx/6AvTfhCnO2sI74sF5J3Ig6tabb0Y7jkLbO73zlGRmwF12DBK+8kDGCojgCk+Bd1w
	 E5eBb6nHgYdVuVZ1c1fR3WTvUOfg8u5y4YoHQ53zLttp2Iiucgjo+HAZCYs92wB80tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
	b=wJ/by9P59c4qbHPBs/MXehxXIf/XKT3/nHzkR6b5R6XVWkqdNI8sMLaSAuRsj54LoPT4
	 b0OCikQtfOxngH4KKo15/dD7YSsc8WS02KbVDIxp9FcdpNAZ7TzddGxxgdZc1WzUS4MCn
	 DIeML9mOrfqk1HWygc3iUZir6w1MOFAzp+oVnIm2X742WFNknzqsqZO/Qv8yEsn+Bkomf
	 jocXdVMEf30auS+8RKopuvTuK0c7xrAGDQuD9H2u5DYybXObVQvcrej72GWEDOd0ykDNw
	 tL0WfOlNdM2HgEcEVoc/Gn/ROD3CsRf2dcXT1sl+j2KQmZQrJrjUvgk2P1E0Scq7njw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T69mlhOW;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FB4606A323
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 00:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FB4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T69mlhOW
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f146d5607aso15065ad.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 16:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172171; x=1796776971; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
        b=T69mlhOWuw36v4V3ulc0lGkBqx7ANN/EwhCx5w4cwAWM/FPR6FF9dHKeegWddJ1SgX
         09g1mrCYJmpiurOuVnGUVEiv/OhjO663gvs6ePV+i01M0TIlAowWmguM3d6Nd6N2LaJD
         BaKa8Ph07IMnx4v+YGBaWCRH85myg8PuXGNasFH1w5h+3cPxWFfJOnik2VL82lM3Og3u
         5h+eeWDK1IZ5WpcFVKyPDEvhXyHvmTYz/nixnWpjKC+KMGPAXCxkwF95dXovi7vUmYLo
         94EzixOeFDKVkFp/ixgP+ranDBah9a4M+bPZ7TDybuckZGSxvqDcwsVLOEQ0BkSAFPBs
         fRBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172171; x=1796776971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
        b=EM34JYqzXcuS2FqKjSfT0suMfhaw44+urEqZJ2OxQIMQYfuQTr/bOte6+eKXG/FXp1
         Tp/zVyb5e0E4dBfkRS9Ims1KYJ7qXayrHVvnh103QvS7tAiEzXwXw/h8LcU4WSn1eCd8
         Od7gwY1rPddB3hWAjQaM7bEgyRDALRFvcE7lpyt2UHEw1LpFTT8kSYEWNJS+JlLKZH5f
         oYMVFE1J2peLKVA4v8q3pgHI1mG3t5lES99hKGNQ5u6cQdM+CXcEfmwO3IF9MCxX6V+X
         ZbE0hqCyr26KW4CMBQ121ryWsf5BcWtI5gqlvMK8JbSlG3KxhdQn+0T1ZB1/OvVTiPyr
         uA6Q==
X-Forwarded-Encrypted: i=1; AL+hErEtMTAPe92i3ByFQ7X6aE+pZ6BvuPhu/LzIUTJVfzkGcvs1sUajBjHO0mCDPIA7koW7NtbPxQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9L52LqkObcbGrtZyDhqTcMWg5k9ffcwzT7QhCD99In6wvLClA5
	JJ6eCkFD7PnzqGSYUGVGhS7Sl2cfxmEPm4cshect1wzThgIZMSEfbn5ZpkN8WwIeDg==
X-Gm-Gg: AZFdTZcGdvY6l+PkYXXjckafwU5EEaMkgqmi+la776DPQsR/xxnrLDMWxnwI+b5PuY0
	amW4sskW+aD6T8TC0fB30GDZYoQqqTGmMaZjIEhzrUajOFo4pZEt5GcE/46g86AYNPNBGmGc7t9
	pBWgC3SNvoS/EGO2MQD2KX+MGYOHca5dLo096m4M4fPt4e7T+0nTDZPq67bYF/dXHQgX0RjfZzY
	QMRpMFh+xuvVMkKzCptBy7bgpVxBs9MJOgAmLChpvAaJBVc9G4vAynzT+8c3q6uvb0mWIlp4BHQ
	hOyZggPzmTIm3kNTBxQXmuSMsILzs21XUtGt34XZQTN4x5sEyYqdh5EhEJ1YCj6tZvGb0O12isN
	rZMfmUM+oqd51T0Tp05agTM9kasWZQG9CGqizARZ0O148feVHZKT3THIu6Z2y4Nt2QuXcTDPuvf
	ZHnuTH3BZHW/5U8uhITueAMyJaMg6k/dZ7KK3m1JO2cWpGW3R2ZnovJVkRRrLx1zsmjLA0tp2+u
	CynBlVbWVGOxi0E1MH2dc/Um0g7yjvA67CsJS2f7ywvsOexokHhoBcLyPM6SlF4PnkH4nsG/kb9
	tpkRLiRZdfyuSP94Y4uXxh4XUaHE3cTDoaCCNcFrc0mpA1t3rZgOhF30I66/gcUqs6Wjo5w8GIf
	85N1LYI2Tu9/RwPrVUm2o
X-Received: by 2002:a17:902:f705:b0:2e9:5a0b:9f3 with SMTP id d9443c01a7336-2f179e87feamr536635ad.7.1796172170958;
        Tue, 01 Dec 2026 16:42:50 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d06ee37sm19897733a12.28.2026.12.01.16.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:42:49 -0800 (PST)
Date: Wed, 2 Dec 2026 00:42:47 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Tarun Sahu <tarunsahu@google.com>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, 
	jgg@nvidia.com, loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, kvmarm@lists.linux.dev, 
	linux-pci@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	sagis@google.com, linux-arch@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI
 compatibility
Message-ID: <aw9YIAbHd9zpuRKM@google.com>
References: <20261110050202.529473-1-tarunsahu@google.com>
 <20261110050202.529473-6-tarunsahu@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261110050202.529473-6-tarunsahu@google.com>

On Tue, Nov 10, 2026 at 05:01:48AM +0000, Tarun Sahu wrote:
>Serialized structures in KHO and Live Update Orchestrator currently rely
>on whole-structure compatibility strings or monolithic version fields to
>validate handed-over state across kexec. Any change to a serialized
>structure, even an optional additive field, requires bumping the
>compatibility string or version number and breaks live update between
>adjacent kernels.
>
>Introduce a generic feature header (struct kho_ser_hdr) for serialized
>binary structures in include/linux/kho/abi/feature.h. Each subsystem
>groups the fields of its serialized structure under feature indices,
>starting with index 0 for base fields. When a subsystem adds a new
>capability, it appends new fields to the end of its payload structure
>under a new feature index. Retired fields are kept in place so existing
>field offsets never shift; if the type or format of a field needs to
>change, the existing field and feature are kept intact until retired and
>a new feature index with an appended field of the new type is added.
>Only when a change requires a complete break in the serialized layout or
>semantics that feature flags cannot handle, a new handler or format can
>be introduced with an incremented version number.
>
>Each feature belongs to either a required feature space or an optional
>feature space. Both spaces are numbered independently starting from 0.
>In the serialized header, required features occupy the first nr_required
>bits, followed immediately by nr_optional bits for optional features:
>
>  struct kho_ser_hdr {
>          __u32 size;
>          __u16 nr_required;
>          __u16 nr_optional;
>          __aligned_u64 flags[];
>  };
>
>A set bit indicates that the feature is present in the payload. The
>truth table for deserialization:
>
>  Source bit       Target            Action
>  Not set          -                 Accept: feature absent
>  Optional set     unknown or known  Accept: ignore or use the data

A real world example would be really helpful to understand this. What
does optional mean here? If the bit is unknown to the next kernel, how
does it decided to ignore it.

Thanks,
Sami

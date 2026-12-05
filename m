Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474018;
	b=cegyVoFfSM2Yq/wRM9wSHxAda42Uli+iyzu/K3ejFrGAGwkDkxHLVdcz6ANKwpJXFArM
	 QFyy+IRWucmRw+dX8+wOU1zKpJtVeM23O52yLNYt7Z8eWPYqJWKEQYwzN6RNoQyf6nEur
	 OgvMOXEnNMlOIR/kPpoM2iOkfgLXB7ijdgTS6EGQmUkQunZUzkVWhEcjzUbIew5g+Kwz8
	 SDPBB8+EV+SpRiUc2rsh0x8q9wy9sU61dEIH0uJ0vfh1yIou/aXwGXhflfSkUz/sCFVkP
	 WpyrxSISfysJWQJlDR3E3WyqK26EoCs2X4GKuoi1RZ1ANORPrU8E/HMe2tnhmko5wTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BkzxFOyuKjvF/LoqMvGkr6W81rXsGkv8WMrxWiju37g=;
	b=KyfSHWvuvnw8vDZXxXy0m6t5iL5+ZBpJf4UC3pa1TNQJh0FEmJa55aLQK5dqG/axjtAh
	 1Ns2SryFNUsndCTXcfOoGKIKaUqw5HK7zOcMqXotpRCxIxtZoUxkQq8EF4CAH9EFwC0GY
	 6xK5nsPNEoQrWAPpRgjFI4rlUZNhJxXADUQO4rnmvW7mJZ1J819/dqToPIHS0H60ZUylo
	 JV+tdUxHH6M9uochQ6KyUTWkEItHWKdqBbPm1N7740+SlCu1V25kXz6fNqZyYunnE4Fhb
	 ++XQpfd04180065TBxfpeJcmbvLZnvhvuiPGYj+q+greIPiYSXzq0EmQSKhpmsJKSkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=poIeh0Ax;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03924606A330
	for <iommu@lists.linux.dev>; Sat,  5 Dec 2026 12:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03924606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=poIeh0Ax
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bba5f21b85so11327975e9.1
        for <iommu@lists.linux.dev>; Sat, 05 Dec 2026 04:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796474016; x=1797078816; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BkzxFOyuKjvF/LoqMvGkr6W81rXsGkv8WMrxWiju37g=;
        b=poIeh0AxXCFhpyEbhPQ71Ik7MKRyCHHHTQFv2FLPU4atQnvYfd/RsMok0CsdKbmZ8C
         hfO1AkOpMsvVxYOn1mf4ONaGNyegyz1ajVUmOnhoqKLOtktMVm/iMY/OgC9moBSFQFnd
         EONfDI9H77Hq7TxXsS9EluCX1prlJBFNKhkNfpEN2Yj8MpNI61qL7Q1gsfFEgO/66fUL
         18S3Ntf0kPktG14Geu1GebCEZvItT4/5zCD7gLEhC9TRSmxHQakG64W4k3kXXRlSxrLv
         pFEjZqfeougKaWMrnv4NGENqEKtlGzKeNDijH6FnP8T78VDNah5Cpi3usAntX9KuBiBV
         G0QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474016; x=1797078816;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BkzxFOyuKjvF/LoqMvGkr6W81rXsGkv8WMrxWiju37g=;
        b=NJJhEmG+NwxzdKMyTpX7JWQ9TXWgdYNhP1l7wPkptX5ltn81YkcslC5euAfYmxnrav
         EEMhPAKLf7kJ3lAPix/N6A7XDGcbE6SqEaz6tQA5nRoIgyUcQJtMay2Uv8IOk9HM8wEE
         zBuBre9PPzufI5sHkfBPvxfmnOwmdum6Nv68rvuc3GlQZnCcTAwhUdl9elrXpiWgKqEz
         qpyNC2RzlRytKLQ010olOEoRjzIxeta1H63FnYnNLx0zNtPbkvLgS6+8+88VHIc0S2vW
         zJv0RPrFifbFBnUJUGU6/WQ/yKDVF155UisiygSo3LC95Xyo9ClfvNeCqHJIlmng432e
         +wgA==
X-Forwarded-Encrypted: i=1; AL+hErE8Pj1MQv6C2HQ1Yy3PZB0ZVB6DE6Q0G5ogm2BWJazACIl4SkyGT+ad8/ye2YL0GU8v/3/2YA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+e/2kFpiz3ktNnx97NEKUfGuZO6zL4UZNJP6kOqJirqdN9eI7p
	pbVV4whwc1oB+KbxUgY46ZB6U/+M4H9/Mwuqy2urLaZb/+EywQE+wFKSLLaEe46O9QBnkA2Cs+2
	LZ7yKC8ITworkVnktMw==
X-Received: from wmbf9.prod.google.com ([2002:a05:600c:5949:b0:4bb:609a:3944])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3ac4:b0:4bb:e68d:786a with SMTP id 5b1f17b1804b1-4bbeb8bb2ebmr101343315e9.14.1796474015899;
 Sat, 05 Dec 2026 04:33:35 -0800 (PST)
Date: Sat,  5 Dec 2026 12:33:34 +0000
In-Reply-To: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205123335.312569-1-aliceryhl@google.com>
Subject: Re: [PATCH 0/4] drm/tyr: fix partial 2MB block unmaps on GPUVM remap
From: Alice Ryhl <aliceryhl@google.com>
To: Sami Tolvanen <samitolvanen@google.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
	Matthew Brost <matthew.brost@intel.com>, 
	"=?UTF-8?q?Thomas=20Hellstr=C3=B6m?=" <thomas.hellstrom@linux.intel.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 17 Nov 2026 19:32:17 +0000, Alice Ryhl wrote:
> Tyr configures its ARM64 LPAE page tables with 4KB and 2MB block sizes,
> but arm-lpae rejects unmapping part of a 2MB block. As a result, a
> partial unmap or overlapping remap that splits a 2MB block in
> GpuVmData::sm_step_remap() fails in __arm_lpae_unmap().
>
> This series ports the remap fix and supporting accessors from tyr-dev
> onto drm-rust-next, along with a defensive bounds check in pt_unmap():
>
> 1. Add the GpuVa::data_ref() accessor.
> 2. Add the IoPageTable::iova_to_phys() accessor.
> 3. Expand sub-block unmaps in sm_step_remap() to 2MB boundaries when
>    the swept head/tail fragment is physically contiguous, widen the AS
>    lock over the expanded range, rebuild the surviving fragments, and
>    take the preallocated GPUVAs before mutating page tables.
> 4. Check the remaining-length subtraction in pt_unmap() against
>    underflow.
>
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>

Applied to drm-rust-next. Thanks!

I folded in Danilo's suggestion to rename GpuVa::data_ref() to GpuVa::data() on apply.

Alice

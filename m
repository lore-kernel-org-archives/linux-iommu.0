Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890826;
	b=110LawKEt71ow86/6/mCPBUCzQQysFaCY2IgfkAFwxx/mXiceI7u5s7AoSFhEk7ROG1r
	 3JRwDxX2mdRaF0m5o+iANQZ9wiXduVk1x9Pb143PbW2mrS+7ock0P0jt+yMzARlGUrnXt
	 2C3e9pSA7sLyLTjjanKnGy3HYMFNRn4KQQ7+CfN0Oyw45jnSvmHK3+hAMPGIe8QL8219g
	 o3JFuFFakMwgnYIv2U3q5v1BoS6s9f0m6hVTP8nZ9hCX2vksWBY9OLqi8BaLnGvHHrwIs
	 3N7fZBJcz4Wv8BsAmuLFsjI4yk+mAT874auqXex4FTnqgFePWldYz9MmqdS3uyirMNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MaiRnPIr85BIWBN9Am3zek0ZGak7g/2LQhiYCsX+w2c=;
	b=K783R7Xg5YqC6SX/gcjAg50r0ahc4VTqsVaAx21RD26rgcD1mdbBiFvgCkPRx5hUdXCP
	 bc6IhvgcJ8hMZuJ535fKSbEzMi27BZtGIg6ecYA7vrH8pEBXSo9j+tBLr2LU1UN+BvJfK
	 SxAHlpChkYGAUoU/zH9vdg0wvtNyM7819n244+ng3GAsq9RBB1xTMUZeXGheiJHz9opaM
	 TQqcZ8oO7bcvGOzRzJzjwcbsSVKSUuZCEHp+tbQOZ+9IA59axr+oe0Cam8tFZphwXZtJ7
	 0YRWp8AHnGIklOo2HP55QSlt5BpK1GokuJghk9UB/YxKqGbzRiWQtDulzscDDKc391w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0j+rQO6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF3C5606A329;
	Thu, 10 Dec 2026 08:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0j+rQO6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3255B1F00A04;
	Thu, 10 Dec 2026 08:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890826;
	bh=MaiRnPIr85BIWBN9Am3zek0ZGak7g/2LQhiYCsX+w2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F0j+rQO6Do0Pf8J80uJuAZDsEDCl9IkvuZZfvOdrqCNmTMaQ64HL8xwXWZ/wREXkL
	 HTWjQp1gGLbgNwlpPRImlqpUFS23A9SEFxrhL4KXVwWMdAX2AB/0nfTMgnObMJvJMw
	 qTc7pghu5EoGds3yLYnLGtGSZykC/QuGtzSAppQAzkybeVcz78qgeWFnbDZgmnivG4
	 G83akVVgAZida3K1r4QWwhw8tGGcHmFuWHIBzo7JSCQjts0QJplpIvcrvwTbdMl1NG
	 o0NqSaaM5FOS3TwmZ2di0HT70e2zhUfWNT7nG7/Mbj63NTkXAMD4b01IqLlybkpLPk
	 mEnzSYhlg/UnQ==
From: Miguel Ojeda <ojeda@kernel.org>
To: aliceryhl@google.com
Cc: a.hindborg@kernel.org,
	acourbot@nvidia.com,
	bjorn3_gh@protonmail.com,
	boqun@kernel.org,
	boris.brezillon@collabora.com,
	dakr@kernel.org,
	daniel.almeida@collabora.com,
	deborah.brouwer@collabora.com,
	dri-devel@lists.freedesktop.org,
	gary@garyguo.net,
	iommu@lists.linux.dev,
	joro@8bytes.org,
	linux-kernel@vger.kernel.org,
	lossin@kernel.org,
	matthew.brost@intel.com,
	ojeda@kernel.org,
	robin.murphy@arm.com,
	rust-for-linux@vger.kernel.org,
	samitolvanen@google.com,
	tamird@kernel.org,
	thomas.hellstrom@linux.intel.com,
	tmgross@umich.edu,
	will@kernel.org,
	work@onurozkan.dev
Subject: Re: [PATCH 3/4] drm/tyr: vm: expand sub-block unmaps to 2MB boundaries on remap
Date: Thu, 10 Dec 2026 09:20:13 +0100
Message-ID: <20261210082013.12462-1-ojeda@kernel.org>
In-Reply-To: <20261117-tyr-remap-2mb-v1-3-2a8efd4c8180@google.com>
References: <20261117-tyr-remap-2mb-v1-3-2a8efd4c8180@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 17 Nov 2026 19:32:20 +0000 Alice Ryhl <aliceryhl@google.com> wrote:
>
> +        match seat.slot() {
> +            Some(slot) => {
> +                let as_nr = usize::from(slot);
> +                self.as_start_update(as_nr, region)
> +            }
> +            _ => Ok(()),
> +        }

In next-20261208, for arm32, Rust 1.85.0, `CLIPPY=1` (so no MIR
optimizations), I am seeing:

    ld.lld: error: undefined symbol: rust_build_error
    >>> referenced by address_space.rs:0 (drivers/gpu/drm/tyr/mmu/address_space.rs:0)
    >>>               drivers/gpu/drm/tyr/tyr.o:(<tyr::mmu::address_space::AddressSpaceManager>::as_start_update) in archive vmlinux.a

It builds fine without `CLIPPY=1` and with Rust 1.100.1.

It looks like that, with a second caller, `as_start_update()` is not
inlined anymore, and the standalone function keeps the `build_assert!`
in `io_view_assert()` for the two `LOCKADDR` writes, i.e. the `try_at()`
check is not enough for LLVM to remove it there.

Marking `as_start_update()` with `#[inline(always)]` seems to fix it.

(And perhaps it may be a good idea to mark also the other functions that
access registers.)

I hope that helps!

Cheers,
Miguel

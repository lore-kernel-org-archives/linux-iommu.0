Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369043;
	b=FzWesrX+rr/kPWI7iO//Cb56xWBEzYkn3cDaSi8dhyUPIY3KvZ+Dem1xhRTqQPijNea4
	 EAfNkqO3pZoFzW98wTEnfS7rFdTDN54XM2ulm7S0Hvf8HnFcpf/Leiazoux+TT8gaM2xK
	 v9aEeGq+8qFWbVNb49zIT14tsKBAMoHh2KKv8gF7l9G8OeRVeLqTRGlpL3sNtcHiEx+9k
	 XbYZ/0G24nhYfmKvxpbhPir1+M2OhQoIiE31HjNTD6290xRaKefnsfTTqK/a+ZiHALi1I
	 sahyCW7T/KSVeY0W1OoQ8MFdXiqPCflutUt3E+18YmMqUF27o9jVnbfy1fVtYvKLEhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369043;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jRLuxFYAZ8cG1yI/uyIeIurhZnZaLfgqybV2bqz4paQ=;
	b=IJ2Hh1YWsDCyXWKzehKCTsaTjMA6q66UsfrdXd1L9uY2oGOaLoCNKMADor34tyeTsV3T
	 npv6yqNnwPXBF1rn2yWLC97PLHK+dn15QqpsCOTjp7yXw1N20/FvqI8Uwz0MJianilnw3
	 im4Zphzz5iX/s75XHPcatvC76mU0i+xJ26XlC8c8zegHrUkjvAmdDdgLQl2pi4bqrTABS
	 w8wyOpCX9qbT787+14SNVX1Xhm7QkrYCi2RnrDoBi//1Dy0wfgXkWHL5955gYdhhYeeUk
	 vNFcIohOeU/sHwu6lbxJeVS2Aa0i0vHI/4Y2X1FDPRuqy9yjr71NaIsmLbZmbYZ6bUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25C1C606A32C
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 07:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C1C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 9C837245923;
	Fri,  4 Dec 2026 08:23:55 +0100 (CET)
Date: Fri, 4 Dec 2026 08:23:54 +0100
From: Joerg Roedel <joro@8bytes.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Will Deacon <will@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Matthew Brost <matthew.brost@intel.com>, 
	Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, 
	Robin Murphy <robin.murphy@arm.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	iommu@lists.linux.dev, Deborah Brouwer <deborah.brouwer@collabora.com>, 
	Sami Tolvanen <samitolvanen@google.com>
Subject: Re: [PATCH 2/4] rust: iommu: pgtable: add iova_to_phys
Message-ID: <axJqZlh1WdkVO-Ua@8bytes.org>
References: <20261117-tyr-remap-2mb-v1-0-2a8efd4c8180@google.com>
 <20261117-tyr-remap-2mb-v1-2-2a8efd4c8180@google.com>
 <CAH5fLgjwOypVwBGaac100KiyCCwb+SqQU6Fz=CO98tJCd3zG4w@mail.gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAH5fLgjwOypVwBGaac100KiyCCwb+SqQU6Fz=CO98tJCd3zG4w@mail.gmail.com>

Hi Alice,

On Thu, Nov 19, 2026 at 05:23:22PM +0100, Alice Ryhl wrote:
> Joerg, Will, any objections to merging this through drm-rust-next?

No objections.

Acked-by: Joerg Roedel <joerg.roedel@amd.com>

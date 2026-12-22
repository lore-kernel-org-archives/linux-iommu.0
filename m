Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903681;
	b=Ncer9P7/d/keQdgTCP8vDeEgBVbYQeS8unZFYHxKVu4hzGetovPaBqaiUZ5MFEe699YU
	 kgmi1KPn53YGyv3+sqS6sfI/7YrdAZp3Jlc1EhytCHjDQibv+vNmpdP7zUpxiHd/Z1Cah
	 vg95+60mYVCwCSSJvcXX5ZbRJDVDQ6QEDW+Kg8SrXK6fnmQ86isTZVda84UXoTPNGijoM
	 0Mq0VzYmdspXRXuqSBbiiNSOP91cqGgxp/P5sKbOT15vWYja+/hII+a3XFr1LRF9zuh5a
	 55B4Ee5/n2wEhzIWxe7ZsxglgLVBr5ldk9DrxjPIe8ikk+rQOU5B7HuVbTvLSsnVA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903681;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3Rpo60GPFswZx0dBav0QD6Pn981NVfepdoPts4fqFrw=;
	b=gV3cQUvPCR+6cWtjkeUdifRT3E3cQRlosLbLLIuWITz4xE8Iju7kcMltb5aBDg6f+J1c
	 KXOWGcjKcaLnnuijOjtPXQotK69muliFW9uG2+Nxpvyngo+7KlXK9lE4B07BSPFXvAKiP
	 xx1S6JHdVAOD9zKsRm6L23PkLEwXvF65pR8tsEGsquLCCtBGcPhS+iVeiaRhQOcExMJUm
	 Z9lOIeLmT6RHT8POZq5iHik3Lja3mVSSenYfY8l6HgijpBypEti890AR/6AOYkdJaFsno
	 O5Wz+S9E/fj2Ff/Nb6cTDD8Q3M6P4nqxQcwal5a0Olh2GNXECFkAWbActmUy0slQl3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ds/gBsgj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3996E606A680;
	Tue, 22 Dec 2026 01:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ds/gBsgj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EF2D1F000D9;
	Tue, 22 Dec 2026 01:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903681;
	bh=3Rpo60GPFswZx0dBav0QD6Pn981NVfepdoPts4fqFrw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ds/gBsgjq0M/3Hs73VVXetJAzqAJWPymVJEUPR4l8ACzEsB7AyhJcK4raRXmssvVZ
	 bJjZIkvWOUg1k7hpTbbokL6du7oPDtJTjBr+J40TFirDXHqkqRHpVTvKzha87q0sbD
	 W9+oSs9q/O2DYrG7+iFnu2VCGnYl0nEQL5ejId0laswn5mRb/D3ES367Qn11wtMEVV
	 xisFVZHUIUPlYGNukf551EX6NMmi+Nj7+VbOVBA2yREdvLR5aqXNPpvBDkB7zPnTcW
	 tIgs74VNHBSAQGUv5+CHlXNS0kOfVZvsWpQ99fbGNnFbe2lBKGWtWG5KRFbP+kgsNX
	 EIQuNCbVyRXTw==
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 09/18] iommu: Add APIs to get iommu and device
 restored state
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, 
 Pranjal Shrivastava <praan@google.com>, Robin Murphy <robin.murphy@arm.com>, 
 Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
 Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
 Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-10-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-10-skhawaja@google.com>
Date: Mon, 21 Dec 2026 20:41:08 -0500
Message-Id: <179790366836.2593083.4747045775792937761.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=345; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=ZMQtjwcqbhkuLtgnEDIUbvaiZOWnBcppMXpwidT8VpM=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKdU45FVEgonhLmjSepdw5VK4ybUBUEz93T25/
 nZjo9DG+9WJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynVOAAKCRC7dyhM23N6
 3iuGEAC4dsAKQggR+QxZVWuj40JMSNGIIHX93HfX53WkIbazzzNRX+XgrUZXrhlIw1ekAE1H9yl
 xD1a73mVv5OLpDgDqaVdnnLi9Um2GDXcV53wG8Kp5kI/S2saoA2iPIfg16vaXDfhBWm6JaizxSN
 +B/7AWB72FhxJwVmxaHITarvHNfDKK5DWJWJqiqIvwXXdGaFZEOu+HvEJ9dBUlTmJa3Q4EdMYhs
 gwg4nx3HRIx7EzklMNMuKZrk23sVxKDG6/boePgfFwPjjNmSNw5kKd73f93WnlJtNGs9OpSI6vd
 7VwvwyQ7i4wYbwGq8/Do0pSpN63yg0GiNfadLvEbF7IUXRj2AgUbbr7wOJcDG1K8Y5WqShDpP00
 FZLeDDJJAvpTS8+7sSDBP923sMACOqq67Jc014INgy9e5bMB9bn/4awJBd2oB4Xjd7moEqGQ6gO
 hSmxHT5jr22eOmaQqfoLKKR54O0ce920ucc38yAZPrfy1/cWMz2K699TmbSiHeXMH1NF5HO42u0
 bpmVhiErWV8S+p53O7yuwYm3PigcKqqGaSzez4VqGFo3mM5Gqq4GWVo4ZNt/Kyb1Ge/yq2XXPzn
 SwLXnJGc90gvrphB8eFOPBi8euxrE5msr6V6bh0357/0fUOlk09vT7Sgouh9RM3ru5O/Kh7RART
 s/Rp6XCWo1AmlmA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 01:16:39 +0000, Samiullah Khawaja <skhawaja@google.com> wrote:
> The restored state of the device, domain and IOMMU needs to be fetched
> during boot in the next kernel. Add APIs that can be used to fetch the
> restored state of a device, domain and IOMMU.

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


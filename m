Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903683;
	b=y17YmABLD1IbQBn1jq2Y422HdWlGfpbsTr7BtPLpQsILZSZC4MdjxLfT0hjgWJj+nzj5
	 pYc0xvNtlldFEtvqtL8isa0crdnahddnsbWwu5FW267yxwLHfxmtvIB/iz4AkC0bUAlsp
	 ovnnB0NrgnISwgd/jPK9AatT8ERZg2kKAR/OnKN602MKfxY4QrHcN3hs4zusaCWBtGyj4
	 PF2TyrTyKcsefYSvNw9mKmtNCLNbHyCx+hunNPD1txx/UDFW7jsl3RZu28Izf24zclIE4
	 VaCb40O5O0u5hSEzBYxMMOxW9tHjGAYaH0PNu8snaoF5hL4LnW8MVzxP23rzTZkj6+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903683;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fwt0QmN9Zt+XzjwDWbuSounZxUV8THaJ3XsfDNryADU=;
	b=clYVXhpc+a6qXFyXl/XIdLQLW76Z6kmm9xmUgRCXlLv/KKMJUTlVN6IU0lhry0TCvjl6
	 NwImEqupOkFOzkYimBpfPanIw1xjTFPpGptrvl4XKT1i4O/vCXnTY63iXFY+5Kng1SrgO
	 6MX08juRV7W/BU3yvnTMVi9u8uJ5Re8yG1/LUEk1NVgSCvSmmg0QHsWVVWlNzKd4vYQkG
	 53fhHdPiubfyJ3/1i3jUA2/3tgfmjOT+ZMSTYYKOmfQQXmcfxNVruHRqw5KruA6PAivL9
	 tNulviGWtfH9cod/afCkL1avf0PO+n4M026xexBcOHC0+BvG6hUC8Bk7vx97hCZil0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i97bEnXg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EBF606A68A;
	Tue, 22 Dec 2026 01:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i97bEnXg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB4A1F00AE8;
	Tue, 22 Dec 2026 01:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903682;
	bh=Fwt0QmN9Zt+XzjwDWbuSounZxUV8THaJ3XsfDNryADU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=i97bEnXglKPguYRD1VmPk4xD6ut2EsEXCiAu7bZLosYsu+tycQVpjtUfUZZflGYqt
	 5xNz3wVwZ+Me7kv2LyrNkXj8P3jmLLcGc0/BhIWA6Y0r3w8doFglyvLXQHhZzJZfdB
	 CH8x812vHpgQpxhyxsfSo5ET9vhmmTslpG6hMZUgSAeD2blfkRaGhp7zRwley4OX8b
	 Zh64qqVX9bVlk9yRTQsSi0MR1P8zO0ZnorkG0Z4BvzBZrB4t38lpl+XRNi3ZkIEccU
	 VTue3PxJy/ThhutrWAZTQo5VqDWzh1lPqakp2imuW+iQqALPVYCBvRkiffc3ZxgGcC
	 PjmivSz7n7m/g==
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
Subject: Re: [PATCH v9 10/18] iommu/vt-d: Combine disable_dmar_iommu() and
 free_dmar_iommu()
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, Robin Murphy <robin.murphy@arm.com>, 
 Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
 Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, 
 Ankit Soni <Ankit.Soni@amd.com>, Nicolin Chen <nicolinc@nvidia.com>, 
 John Starks <dev@jstarks.net>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-11-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-11-skhawaja@google.com>
Date: Mon, 21 Dec 2026 20:41:08 -0500
Message-Id: <179790366837.2593083.1133627130132140608.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=587; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=D9JFAgsJo6j4wVuBPEweQ8I3dJ1QicDcQxG5h2R0Lqg=;
 b=kA0DAAoBu3coTNtzet4ByyZiAGsp1Tmih+RX4RXP3XSV9HiRg8emED7/Lk/+0li0ltZxJ0XCd
 4kCMwQAAQoAHRYhBEExqpPstG8a8H82Yrt3KEzbc3reBQJrKdU5AAoJELt3KEzbc3reOVMQAKu+
 L7RZGy3URmR/QR4DXwlX3Xj4nitmtoET/tywRYYHULQHD1EemzsxNMKFeRmesTEjvjIbDqEZOsh
 oR1Uupp2q9g7Gm1lOGzPDDrEKkm1OI1d4W8FkFpPkOuCEc5YPSjKvMyyWmjF+pd79jxs2uxqF/d
 OzWvnxHzVyVUCQUO6BC/eD50zBt8DPIFBhND7HLI56K5VRxwh/mCBrG1aAlhoOvg7t4iLVWZkhW
 LFX8qTnwDbHIJ5wtAQXDvocl+ToddI0hNqBC+r2mLYNpT6yzPiRVMXmixiBrFWmHGMrMVqyrSkj
 KGKpxapMLRGtUHrs+vn6SN8raUneslxk42/tzbGHE4PO/0/Wa3RguCFt7RD56A87ZmrO06/ksNf
 D6I6/PgGx1kSOP2G9+eax3Udo3dxKfBUIsKyIK3NVVrsiPPCJ2M5grrqoYUVt4/V4JMIgKaZjsf
 Vj/Gi1qXAfevctW+5AfnaBMHWGNKaGsGJscwi0W1xjk9SUYOcMrm4L9tFH7EbDyBFS5hSq/FA33
 7GAauT84Sy2FV2no5weW6SATYTE/DXJgAMozRXfe8UfN5yOm30FcdakzKNSyB8Ur41WY/bectSA
 uQRr0Km6f2iRHvZlAout3tSUF1QWXCn5Tj0Se7omKtMmvSZHlvoXKHGSXdVAcwGLSx2yqNqb6O4
 WK5zV
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 01:16:40 +0000, Samiullah Khawaja <skhawaja@google.com> wrote:
> Every caller of disable_dmar_iommu() immediately follows it with a call
> to free_dmar_iommu(). Combine the two helpers into release_dmar_iommu()
> and simplify the teardown and error paths in init_dmars(),
> intel_iommu_add(), and dmar_iommu_hotplug().
> 
> Also drop the early return when
> WARN_ON(!ida_is_empty(&iommu->domain_ida)) triggers so translation is
> still disabled before freeing the IOMMU resources.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


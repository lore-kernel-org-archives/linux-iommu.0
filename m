Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299496;
	b=1TsTLxG982rmkEohp1Wfljr4nG6qnQWZ46k3mRcbVlcq18O+jQK9bvpRVxYmmPn888sU
	 J4ymwpFoRzqmyUmvqsTsOfqnhCK96gbSjpzQHnvIUJCgimYxPRKi8igXlYkZtlkLiKJL/
	 7pGXf6UqsFliSoon5O7miQ79wxxFAORb4Ta1G3R3LriBeSd9it5JX00KVdlUCjHFSFK2o
	 B90NKzcu2rj4mUTIFArn8eY2vrW/9lkyuPamvonbutvOAymFS1kRCxuBa/7QB2OVVUZjA
	 YTeiQoXE8plsAHEXq8x+qQM6Z3OQoshwqXc2HP62ZjmapvIlsGvHPUYj9lau5c581cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=/dyempvKqC2hLw40tgyobjuxSjvbz/vnpIvLlXpMnQ8=;
	b=3yA7DbAEzLp1Yp4xqJeKxxEKG77D9TUB88Be+cni65N/dD/1j42E+44PeWce5XGUMAeD
	 iZWVHsruHlRgsdC5w5piX7i966lDAZUiKjyHTqv1407Ovc4BL7kl/7EHgWHRvKA7KQgkP
	 LbPSAl8ftuWQcU+9FM5xJ4z2kGs1L4KP0PCjjFEGHf3nlYr4fudDIDKMHwM84C27gSaco
	 8pb6nJv3WbGSn2/Y2sVVZbPGbNba6UUdO47jfR74hyf+OhaBKroIJXSYEz2WRazmRLW08
	 XoVVA4LJVLy+tAsXQNeFOUZcCo+7Bku8JfvADkLjis5GwPBukadBbUXdC+Ovi55yx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNJeldgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B0B60A5BD5;
	Thu,  3 Dec 2026 12:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNJeldgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C99B1F00898;
	Thu,  3 Dec 2026 12:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299496;
	bh=/dyempvKqC2hLw40tgyobjuxSjvbz/vnpIvLlXpMnQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GNJeldgmNw25QdfDljBkKL12FZaqLEqhxrgWNGf9yVmCRZw0bXPsYcMJhAeXZzawg
	 uIEaU50UNTWTWBu6mWN8bSfbfSNdSf/tIViNyA34ySo+p14XWmSD4Iu7SyHUKBRBKs
	 X1jptJB8XYerY6876vzvT0gyyOTMNQ48epDIuLTppHQBUeESg+jf+xLHpPGbKd6E9W
	 /NUJ6gH602gEvtLLwsn1Yw33zGgIz8Ghwyqz7y1s4u0mgvDp72ztSjlVU5E31E8suw
	 D/k4ciEtJ0903QT6b4ALuFB93lD9ZsUA3MC5+t69+6rTJnsZz3j/Vp9Qw8WnRXnnme
	 h+24dwkZa5IjA==
From: Leon Romanovsky <leon@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	Johan Hovold <johan@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Mans Rullgard <mans@mansr.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Cornelia Huck <cornelia.huck@de.ibm.com>,
	Andrew Morton <akpm@osdl.org>,
	Jeff Garzik <jeff@garzik.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Dan Williams <djbw@kernel.org>,
	Lukas Wunner <lukas@wunner.de>
Cc: linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-input@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-coco@lists.linux.dev,
	Alexey Kardashevskiy <aik@amd.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Greg Kroah-Hartman <gregkh@suse.de>,
	linux-sound@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: [PATCH v5 14/33] cdx: Propagate DMA configuration errors
Date: Thu,  3 Dec 2026 14:03:36 +0200
Message-ID: <20261203-device-trust-core-v5-14-485cc6eddd46@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>
References: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>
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
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

CDX reports successful DMA configuration when firmware setup defers or
default-domain acquisition fails. Driver probing can then proceed without
the required DMA setup or IOMMU ownership.

Return the configuration result so driver core stops or defers probing
instead of allowing a driver to use a rejected domain.

Fixes: 2959ab247061 ("cdx: add the cdx bus driver")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/cdx/cdx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cdx/cdx.c b/drivers/cdx/cdx.c
index a118a89a7779..0a030bf52269 100644
--- a/drivers/cdx/cdx.c
+++ b/drivers/cdx/cdx.c
@@ -367,7 +367,7 @@ static int cdx_dma_configure(struct device *dev)
 			arch_teardown_dma_ops(dev);
 	}
 
-	return 0;
+	return ret;
 }
 
 static void cdx_dma_cleanup(struct device *dev)

-- 
2.56.1


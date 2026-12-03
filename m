Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299468;
	b=iCTnURKTIkEetSXscckfWUV6liQ/HTpWzWd5aYODQfVnAyO9wwv+c0TAV19jc9YGvV+X
	 +As1davYex3XAZvmimm/r0HZuzYVVCsuN3AC3W9lx+J+yT3I7gi94SiPL8CDHCpGUWaxc
	 aMhRS6GcXay93kE3uYPfSF7dV1NdCpwt8YEG3L5gRfSsJUMEtdW2po6hsKKHICAQ075ZU
	 BwhOG++pCIxK7I4uqsI83ZBk0Aaf3w0QraNGpQnVU6MkZAYzwwW0MoIm/zuDlsNyv8mWe
	 IqrUw91vSKcTLWvsybKuYh/+0bMbxiVKBROd7q4UoMavO4jVcLGzRXziaDNC3BPB4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=yzzw/V7grN8jZc8lzn6DA77xmE2zrOZZVKyOm9TQrkY=;
	b=aKjxRAWFbYSPHNOW1Zkx0XtJPStpWVzxSHrQoSpPjbndxWWrl9GEZO1+V/eWoikdAVpI
	 rYOIjvIe/WtEX+CY58+RVmRXgD3g/nltRyl3FcovIr5x+2uYfA+eawmzdC/I1kmSwH6Ig
	 gRmH5QEDBCY688Dy6x79UGSBHwtyIFEzlINmZgActZMdTXGAU4VpNptpgfCC2XgsHNuu+
	 FbUrtYJVOLW61w8HPjnVIcYdspP8Rva5NfgAiIUVffFOVdq5nr336FRxeHf/Vfx9W6ryy
	 YmA5vr4cK2kQ9YzBpqp0UdXXXaMf623M1pgybyi6t0rOQprUQYz21FZPkP2RUiJ5IpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fN20O7K+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F84606A695;
	Thu,  3 Dec 2026 12:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fN20O7K+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65FA41F000C1;
	Thu,  3 Dec 2026 12:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299468;
	bh=yzzw/V7grN8jZc8lzn6DA77xmE2zrOZZVKyOm9TQrkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fN20O7K+h59oD9ggHa64vkBGIb8ECcRZShHg0Eej5MciRwMsEwUbNEMEr2b2stJAC
	 4WJB6y6kkEQ7IUcsZC+2KYcxV7PCAZLYVgdhcPA8w4WVc6X0AH5BNqSPIp1AVQKmaF
	 UGnwF5zmUwwotGyS2+4bswZ+9r8jJrAbsO1m/rh8tyoU4lBtSI/8okG/3jgE7mP3a+
	 4uVB2gtf7qF+N18fAn9Xt+SKGgKf00DmcaQjs/rwt2/ZskW+5ssRYVGMftTTYB7IlV
	 INNDPaCB1cOm1IbAfX+j5g2Krh1R8m43HGS3vcR4AJfh8TWGpv78i9+hRHEPpmcrPX
	 9F66Ho4imRFuQ==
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
	Jason Gunthorpe <jgg@ziepe.ca>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH v5 09/33] ALSA: usb-audio: Release interface claims when probe fails
Date: Thu,  3 Dec 2026 14:03:31 +0200
Message-ID: <20261203-device-trust-core-v5-9-485cc6eddd46@nvidia.com>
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

If the first control-interface probe fails after claiming streaming or
MIDI interfaces, freeing the card leaves those claims behind. Module
unload can then race with registration of the claimed interfaces and
leave dangling driver pointers.

Release auxiliary claims when discarding a newly created card. Preserve
them when a failed secondary probe leaves an existing card in use.

Fixes: 9ad3d6ccf5ee ("[PATCH] USB: Remove USB private semaphore")
Reviewed-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 sound/usb/card.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/usb/card.c b/sound/usb/card.c
index 59979b793fe9..56ebdd61f72e 100644
--- a/sound/usb/card.c
+++ b/sound/usb/card.c
@@ -1090,6 +1090,13 @@ static int usb_audio_probe(struct usb_interface *intf,
 		atomic_dec(&chip->active);
 		if (!chip->num_interfaces) {
 			usb_audio_disconnect_components(chip);
+			for (i = 0; i < dev->actconfig->desc.bNumInterfaces; i++) {
+				struct usb_interface *iface = dev->actconfig->interface[i];
+
+				if (iface->dev.driver == &usb_audio_driver.driver &&
+				    usb_get_intfdata(iface) == USB_AUDIO_IFACE_UNUSED)
+					usb_driver_release_interface(&usb_audio_driver, iface);
+			}
 			snd_card_free(chip->card);
 		}
 	}

-- 
2.56.1


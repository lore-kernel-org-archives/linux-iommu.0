Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299446;
	b=18WHMuZrQWB6bm1CfgJ9SlNOfSiYCleAfoz/n+sD/PEnwQsSlGwEhkM9qeZtC8Y4Ye8L
	 M6unHY+BlNrH3wNupqsq5vqhpLrqk1TaT3XexPLU6bWZcwtnt8I3W3MqloyA7futa1h1N
	 88R//t6WiEHyNJjt0pSc2g6BZGTAqjR/XwCSpO95zXJk7br2tY88SIzc5n1ERdtVd4/mZ
	 lhDJ4rWsDbu5RH6D/+b3ay4McqjhrPWI+PzzQ7RVtJTWezaWIi0VS+QXUe0PQ0OE1uGkT
	 jfaZL+b55hXCVAr6jpe3zAoYA/EyeU6gtrJ+bvyOnzuqPYZV+yPqrEcZyX0bmfQ4wjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=qKjX30Xmh8c2by62qg+aIN48fEu7Q38irWMe/W+dWzU=;
	b=GrUnLtKctoTuMMrkk0w+JGEPwoMlnrQiL1ormvQ7w6CFOYaUjLJyPFF1UzP30Vxqbw3Q
	 i3ZLvx/tI6VfEM8uk3ZlBd/wNA+QWV31C9V7q+rJ4JWstse8UX/JDRn5AwVLy0k+OvYeb
	 4Wk5SOGf9aHdkk9C+HMlRsHhye4e0VpX5+533zvrcxLqvD7g9r6B7tw7y3p6CqIs8fysd
	 EgQgYkAxMPk5Z6y5ZPz55lBm+O8e+35NUSiFstoQ+j3VpJJgLdE3Tip865Mb03MnX8NLH
	 lzlCF2dZZUWSkK9WworwlNiZXonP8EYjBDdZGFlVflBwC4enqP34G5mHJ8XbwSFleRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwpwALwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A67606A32D;
	Thu,  3 Dec 2026 12:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwpwALwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F1D1F00898;
	Thu,  3 Dec 2026 12:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299446;
	bh=qKjX30Xmh8c2by62qg+aIN48fEu7Q38irWMe/W+dWzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jwpwALwT5Kq09/aKmUIoBVq4X5jrB5/BF2JcI9Q01tj4TWTyCy/6+HXCptod/99Cc
	 3Z1vzgaKeTIfwdUSk5TeTtIQKmODJXr6RASklw5s+HiSBsJNDlJ4KvGNrfnKqDJlvt
	 IGvh9DukxsjpaIm1GrMnSRyTAem8KWnvTGIMikKnYr8WWPE0uMF1VrXIM7dYEK57xz
	 auYsPTLd07QABYRP6hp1GgTFSlJN1irTW3iRELvQ2LNP3oVev89m7JfLRv46yDK/mE
	 2ElXZq7mhuB2xtmUAqN5AqWbgMJF68PM7knTqpYWfPuApYxnXg6xGBOqCg2WkF/+ui
	 X50rSVSCvK8dw==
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
Subject: [PATCH v5 01/33] wifi: mac80211_hwsim: lock device for manual driver binding
Date: Thu,  3 Dec 2026 14:03:23 +0200
Message-ID: <20261203-device-trust-core-v5-1-485cc6eddd46@nvidia.com>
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

The documented API contract for device_bind_driver() requires the device
lock. mac80211_hwsim uses it for a newly created class device with no bus,
so no automatic driver-core path can bind the device concurrently and the
missing lock was safe.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index e53714b81ec2..b796da3dd54b 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -5769,7 +5769,9 @@ static int mac80211_hwsim_new_radio(struct genl_info *info,
 		goto failed_drvdata;
 	}
 	data->dev->driver = &mac80211_hwsim_driver.driver;
+	device_lock(data->dev);
 	err = device_bind_driver(data->dev);
+	device_unlock(data->dev);
 	if (err != 0) {
 		pr_debug("mac80211_hwsim: device_bind_driver failed (%d)\n",
 		       err);

-- 
2.56.1


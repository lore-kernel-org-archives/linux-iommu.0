Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229749;
	b=K827fNLCgoZKnewjoRHeSkXFfrcyIgAj/Rhnri3ve8ubkp+ZSumAwz0Qcky+f0C537zl
	 q5YEY1X0/BeB0D1a7BM/tnJ1+q300P/+eh5CdYzwvDQOeN1iKZXvWY3d7ABzUi5mT9zUw
	 FLlpCVUCF7xSnwpBTA9stqZfBsYGiX45k/EHybVsqtjs0epud+nZQd5Xku0dmTF8JnNoK
	 rwpdJWL86mL6c2RU6FE4hY3PPyNOJ/Xt1ZwRRUvJfr+Cg6UBzrXM3JCwp004NpGxLJM8/
	 nrDlUapDPt/CqcfwoZthD+WlCwdanXjRc8kmQ6kwOI+EaoAUydl0fZCOa/s07eGthUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229749;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=Xbn9YmvmsskCJ+QnfogPRgcIuemsqMgnoR6ratxeSUeW77Ap2/V/jSbjm4FpPdBQhe5Q
	 dihD4VbEKdQ1sUA/mXt45fUlzmNOly2WghKF2dyi3gUTOcnohL80W638RemZhVqJx1YUF
	 floHBK9mxo6eqqjAG3sSatf/RoKPfM5ChpxifhCqgcYtwrxA4p2ZJdnDMh8sc9QIpufsE
	 uN/Q3yVTl7e7oj93PVZshAqNmi6etVA4atmUo9GUP4nxh5aEt06MfzwGPFYYuRCBXuxzR
	 rSMUj1BmWs7+oTx8fkMNVYXIxC4rq86uvigNeX+4YkyzYKgE1+u6GmFz+HgcvL7e3Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JRy129g7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1BnnpanJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JRy129g7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1BnnpanJ;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C29F606A31A;
	Wed,  2 Dec 2026 16:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C29F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JRy129g7;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1BnnpanJ;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JRy129g7;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1BnnpanJ
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7ED762267B;
	Wed,  2 Dec 2026 16:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796229746; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=JRy129g7B5xUbJqAoFRIbMxIJ92NaE1qBqYQDx/9v+l5PrkWIl3mcbUpWW5X6H1Ti2KwcR
	yRooB9bSKM/qOapJauNLeKS+WVfUaQZ3Uv5icRSxUhFwP6GAFBnqW7hmeIr7uOr252tcwp
	dr/D5SlkQrklQJNlB2rXCBtBaOYI6G8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796229746;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=1BnnpanJ4qbxeK/O2HQ5SbzqyRabZKD5YFbXxAC+xnpXlQLJ+OvJBl5U/ss45YVX1WFTmd
	wBJ6v6OeZ+2uuZAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796229746; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=JRy129g7B5xUbJqAoFRIbMxIJ92NaE1qBqYQDx/9v+l5PrkWIl3mcbUpWW5X6H1Ti2KwcR
	yRooB9bSKM/qOapJauNLeKS+WVfUaQZ3Uv5icRSxUhFwP6GAFBnqW7hmeIr7uOr252tcwp
	dr/D5SlkQrklQJNlB2rXCBtBaOYI6G8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796229746;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1ZWt+H0Bhh9geJENp/9FInAUrDFLnv+HbCM4WxxSja8=;
	b=1BnnpanJ4qbxeK/O2HQ5SbzqyRabZKD5YFbXxAC+xnpXlQLJ+OvJBl5U/ss45YVX1WFTmd
	wBJ6v6OeZ+2uuZAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CB76B13505;
	Wed,  2 Dec 2026 16:42:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id teo+KHBKEGuLbAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:42:24 +0000
Date: Wed, 02 Dec 2026 17:42:24 +0100
Message-ID: <8733sfws5r.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Leon Romanovsky <leon@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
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
	linux-kernel@vger.kernel.org,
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
Subject: Re: [PATCH v4 09/33] ALSA: usb-audio: Release interface claims when probe fails
In-Reply-To: <20261124-device-trust-core-v4-9-037eb0d17b1f@nvidia.com>
References: <20261124-device-trust-core-v4-0-037eb0d17b1f@nvidia.com>
	<20261124-device-trust-core-v4-9-037eb0d17b1f@nvidia.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	TAGGED_RCPT(0.00)[];
	ARC_NA(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[linuxfoundation.org,kernel.org,gmail.com,lunn.ch,armlinux.org.uk,davemloft.net,redhat.com,sipsolutions.net,lwn.net,infradead.org,google.com,8bytes.org,amd.com,arm.com,linux.intel.com,holtmann.org,mediatek.com,mansr.com,rowland.harvard.edu,perex.cz,suse.com,linux-foundation.org,de.ibm.com,osdl.org,garzik.org,intel.com,acm.org,vger.kernel.org,lists.linux.dev,suse.de,ziepe.ca];
	R_RATELIMIT(0.00)[to_ip_from(RL1dqoan3pgwcfehz76nsa44dt)];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_GT_50(0.00)[60];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo,nvidia.com:email]
X-Spam-Score: -10.80

On Tue, 24 Nov 2026 10:43:40 +0100,
Leon Romanovsky wrote:
> 
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> If the first control-interface probe fails after claiming streaming or
> MIDI interfaces, freeing the card leaves those claims behind. Module
> unload can then race with registration of the claimed interfaces and
> leave dangling driver pointers.
> 
> Release auxiliary claims when discarding a newly created card. Preserve
> them when a failed secondary probe leaves an existing card in use.
> 
> Fixes: 9ad3d6ccf5ee ("[PATCH] USB: Remove USB private semaphore")
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>

Reviewed-by: Takashi Iwai <tiwai@suse.de>


thanks,

Takashi


> ---
>  sound/usb/card.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/sound/usb/card.c b/sound/usb/card.c
> index 59979b793fe91..56ebdd61f72e7 100644
> --- a/sound/usb/card.c
> +++ b/sound/usb/card.c
> @@ -1090,6 +1090,13 @@ static int usb_audio_probe(struct usb_interface *intf,
>  		atomic_dec(&chip->active);
>  		if (!chip->num_interfaces) {
>  			usb_audio_disconnect_components(chip);
> +			for (i = 0; i < dev->actconfig->desc.bNumInterfaces; i++) {
> +				struct usb_interface *iface = dev->actconfig->interface[i];
> +
> +				if (iface->dev.driver == &usb_audio_driver.driver &&
> +				    usb_get_intfdata(iface) == USB_AUDIO_IFACE_UNUSED)
> +					usb_driver_release_interface(&usb_audio_driver, iface);
> +			}
>  			snd_card_free(chip->card);
>  		}
>  	}
> 
> -- 
> 2.56.1
> 

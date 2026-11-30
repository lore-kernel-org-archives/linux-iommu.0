Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035054;
	b=qjz3Of6rPtf01ifyvvPVRXrY7rHugOjz/reZ/3rjU/oqNGlx5q9xm7LGuLaWUeyM9cTV
	 bMNX0TaKFM3g7BUQTpvA1w+WmtzCI3WGitq8vWm73nVcn+oZea86iE3QftNPkb8k4FYEU
	 jSnLdmD2rH1XuNz9gMAFOBtAVSN3rEiqiI+xIqEnrYVHJ1ORRZaZAVAtpJJFSVBbL+MqZ
	 oG49V+JR2U2e0sV2NyBMG6WfqsT64tfoCir/F8ea8EmkoaxjDqQrj9Q7kMviDc7Z50B1R
	 eeaejhFKhc2JBfVx4S569cY+L16/N9sBzyPoZp5jjdj3duM9QSYQnxZTYQ+osFepL0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
	b=aziC8aoA9gGxB+HhgItqPLbdKpHAcxOA/pKOexWv2iuphNpLSQAGFfxchWBgDv18N7k1
	 CdsasL6Gt3cB3xNiV5OkOi6YSmpMZaHIyLPldlkWOn8MiTYPSzDBNbKbmSFm/nLvrRxBT
	 MNio5wTosZCOxwcKNHH01IR+EdmZDNkWozJGptn43qTJdqILYIYY6/AQM8p0c3Sa+kPcS
	 nkDrUDm0gPLH5ahh0wLsMjbyweYcVuXDKpfTQQfrZ1Gisab/gqVraia2N3TBTQazj2X4V
	 YOX/+0tnGuxK/RX4IhyX2Tv/0T6B4JLgL6BNcxg9v79NfWD81zODMPYftpg7+9y3IpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FU9NpWU+;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA458606A69A
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 10:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA458606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FU9NpWU+
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso92477985e9.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 02:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035052; x=1796639852; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=FU9NpWU+jc14RvaQx413rInzjIW69qQOfG8oJsxchQBb1vteyqX87/TXPVUCFEB0V/
         wjBuYkQN4iJNQCHe4jGO4AvYY1EWkGP0GC3hii4FjqdlEEVV8VxHush9PRX+Ca17P97E
         4RccvX6GwqBIvv6JwFxSESGaaLPb3rR56YogTsqICzsR2kDSbSe7JZ6bzL3PgdcM+AnD
         wjwppzQqjsUur5Kt1sMo3vrpxbPOJTfHQz3+1/LrasOKN+hW/2OTjozNhAOSNLMwTva4
         3h4DjJBS0Nu06ghsaA9IjU/WoPj7CG9nyyGCAf9+BuLFjp8K6CBkQ1LjM6wj5QZxWHIo
         9f6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035052; x=1796639852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=aYTdf3dRFpE1xz5LXtpMnBMwsuXBMVz1+gf1ghGm15ADmB2gnX/UY3n6G0FmG7CALE
         N8AJqcKhYrshK43Z3ocurmn7tINK+riG1ijWhm+8uK4HHZv5d3+4yQyjpUIoUyv/87sZ
         PnC+2WBDn7SKcGACLDfqhi2sIVG5QxDQUlqWJQiHdyKt5xkWkjjLcKpNFB49wc5MvmP5
         pORSv/Evb8mMedkG46+wRH7ihfKlmc10qkCZEBKgKdpsU42RS+Vlef0gAKOkKVtnOYcZ
         eG1DK/RZsNCQQoVjT7ObjnvfMLy9QCdKxjiPGtyHC+bQzf1bRX8WidJht1OerUAeiONT
         6umQ==
X-Forwarded-Encrypted: i=1; AL+hErH9spJMgaQsy4AnMec5UhAlyvz6C+zMm3a28j2TLSkU+i7JYCI8ZpjIUN5j0GCFejAk04iaPQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/DTDnKxd0tLtFuKapeW44ElxbI9uQS6JRCHGf6jLOZ05UzHzg6
	NCSgZIYbeomM3Mo0ovcEzbF8+g9thIKuPSbu7jPD+THLN2eaaiC49E60
X-Gm-Gg: AZFdTZevShkeLDkC6lhGxgFMCk8Z4itOgsW3Ifj3lDnPrChmomok4kgzdkPlNXA3N5w
	j4j4hmUNjpzQf1J9hvCNZ4RI4UT6hUxmHLtafuJN+UyO0SSYIodq8e+ocsgfqVvmRqMTK90mR1f
	ykKuHbdHcheYW3an4pHg1VTV7KWgOPesHWugjmBULXlJ8OwYiBcXpMh37FSfmeVz8lmYJO0XYCW
	XaIoU2S3B24Wig4I6Bf7SqfuB/gWBHcDQgrSn3djasawc2gnqHDpbPVoPO8eF/QwNklhj1OUK0C
	5sNkSD8Sldv4LiUwYEKL95MZvkB8SnVAhctp5b6eZaBDa4ewrmy6ll/p7zOr565a/tggIsQwHVv
	j/16djt7mcwCdXM2BW1rugcyZf6vdK7vC8IQGlFjNmmekYiUsu+pskkrjnIZvMFQ8vbz+dCX3rN
	THKwaxglOqEiZ9AgdfQ0mQI+Rgeu94Ce8vvCPJStyc/krfVAXnizUOtNScha5LV163heIR0xfgB
	0E8QR31ec1wzKd8TIxoycsnh6oolcEXZVcmS4XdE/0gJTu9aqRSu9QDOjGbes11EN8chmZOKixM
	zRzrRxA2oqSxuc91EFyXpFoN4hY=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr750895615e9.10.1796035051785;
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm578500775e9.5.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Mon, 30 Nov 2026 10:37:15 +0000
Message-ID: <20261130103715.791471-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com> <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com> <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com> <20261127231445.3623202-1-lightofmysoul@gmail.com> <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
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

On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
> Do we know if all of these revisions shipped in production?

1. The vendor firmware has r00-r22 and r25 devicetree overlays.
   The bootloader selects the highest one that is not above
   the board id.
2. My headset was bought very early. Its board id is 24, so r22 is
   selected.
3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
   about half a year after the headset release.

So, I assume that only two versions of the headset were sold: the
initial one with the Sony panels (rev22 overlay) and rev25 with the
Samsung panels. I do not have a rev25 headset to confirm it.

Best regards,
Stanislav

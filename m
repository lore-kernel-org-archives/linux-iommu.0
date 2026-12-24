Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101977;
	b=bZsl037NUGfBfa6Be35vXYM6u6Bn0yhPX2Ctj6qBw95+Lcjql1l/pZULICf5TN4VWopM
	 5cO6vZCn4JwzQwKjrSamvnRF3SyiNstSgCTd4QjPXS8YsIxg4WmU7LeM9xU/rq/k/J6J9
	 pZMDMaTr3HztGVbB+X2zp4JKa5DkfbolCm2JoCxAHqNzKoCHPJygcxOq2ugLCCeIfLwjR
	 PWDsq6+/xv2zSoKEOgJCuaaL5n5um3Vmc4+5767AgblaoYeHX5/CShh6rZn9I6y/kfATH
	 0XlspHmyJPRBSmFq2fbNUUZ3hQ2NmW82bsz+0eRuSkI4U3Qi7KtfqvrSYZvT8o7wA3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101977;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=NsRdQv1sbCuvsKfFGT1IvRl8NDU+AsRNaiD2woceYB6LdHAaXfVIKpPTKaNiw6SK4AIt
	 6rqUqbQZBm7/iFsgg5Pml3/wvSh6kFfQixX1cTsgX6sjZqeK2AGhy5cWwsvj3g0nORvfT
	 0m1dYCsNZQFuaHz62E9+rEfkvfOQBFBhB9Q/qmDE9FOJ731ve/c0QIy0AOVhRm7QsP58g
	 bMuPVcNaXu1vxWWAQbD3UiyU0qR+2XugriacHM4GP8Q1YHFgqf6hNhHkVSCX4cRVDPuQX
	 5gxOq1uw3EfFrtQ4T/OfyFzAw39oY705c+i7UlOyxSZaYb6RYRP8B7Hv+X++3LWsTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HAvKnW6K;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C949606A33E
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 08:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C949606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HAvKnW6K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798101976;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=HAvKnW6KI493ef3A+kbhD0+BdX+tr8nvMSp2gvINsFScyL09HssMjdT83yJ65n0swvdKxn
	rG8BLy7cfoaIKLLHL55Qe4F2Q1+jXpvJxaVfPBe9MB+C+ezXfF1OM3kgyPrRKNMtH2xIBm
	g8u7qmOCPq2L6p7xo31+T7sn3FEvyDY=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-653-x6i-LM4XMf24OQidxSqWMA-1; Thu, 24 Dec 2026 08:46:12 +0000
X-MC-Unique: x6i-LM4XMf24OQidxSqWMA-1
X-Mimecast-MFC-AGG-ID: x6i-LM4XMf24OQidxSqWMA_1798101971
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so22067145e9.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 00:46:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101971; x=1798706771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=zvElJIETkQ6gbuqxFY9VHJmEnC+RAis1//VZObl0oFLlLJQnMzWBQV+aa8j3KcLgoA
         DNajWIWT7lc2A6DNP9Dt6vUis7ULGFqdypkYsomjEPSe/wk8hjXs8Okjg5OqTci0xytb
         HQI2t6o8NijCXSCbW6KFBIPCKzgvidnsA6a5UkjXwnDro/laiLJ0qEhWg3Vpj2y8j/DY
         pW9lkMLvrrE1uOUbyw3QVZu9ooTdbXDBuqKSS5nYbqcDm59q5O5yEeBv/PtBzY1C1/aF
         HRZZ9w1pWnQIOwqPIEKdoGeFsjIXTMy3RmUKFWOFr3sMQWZXm3Uw6UpSgAbHAeYUct6t
         OwKw==
X-Forwarded-Encrypted: i=1; AL+hErHfdQ0K0AISzXZ0rPCbnpdTDmmPwRWntVfyUk0nQ/F1yT07AnXp7NER7zQwBr1ZuHYigUcrnA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHc/c0lHsRjaeSnsk+L+jLWb/9BOEEjUQp7vY0bU7msA7aQKzVa
	WLt7GCFKBk4c8BVjyq/kEWnB8ZpRtR0dFUpt3Q7iHIpkorfFQXq2IhFctrQXUpqLjMxKZjQKuSy
	3mF+zRSa1pMyze+VPfLiCVfp7xNz9YIGHdvVl2tbE5Z62YixfshMjQMls
X-Gm-Gg: AZFdTZfdZTzm4fNQWgpssXobcnVoU8KwL+WlNzQsimTCgCoiVa44igg0dbGEYw6KvLQ
	TiA6MJ67G7dkrzttxV7axjFGF10jWGW2Ln79hsmuAHOHou9oREitRleI9MfOWh72f0jcdCqVZCI
	ZPiFV9S7ilV6gJSdusw53BUBD8vAOw1/hlVLCouHTWu7BHFO9TcG6wmUIIoMF3By/QnGNeAzZbH
	q3QGDG7xtDYo4rf+QsAOlnp5fd90ElYYWgU7HTv7zGDPdigsBsOo9/XRoKyhDn5wTJpChV3eYhu
	a00jcDDYbAl5K0TzRS843mhr7cLUm1ZQEimTODVAwAn8z/qwCtVoFsZWDBLGZm7JRpa8dL0zlQU
	MHPKBo+frsk1QPaqkqZHGgOIOFAICvElc97aNpDIvgHqsD9ZTBQOBsA==
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675615e9.20.1798101971366;
        Thu, 24 Dec 2026 00:46:11 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675305e9.20.1798101970907;
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm26556868f8f.42.2026.12.24.00.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Date: Thu, 24 Dec 2026 03:46:05 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	Sumit Semwal <sumits@kernel.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH v4 01/25] virtio: Add vendor-specific device ID
Message-ID: <20261224034535-mutt-send-email-mst@kernel.org>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mkC-rHTHo_JOglw1lWV8lYuzKDnJqzOm3Sa1G3QyfKs_1798101971
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 24, 2026 at 11:27:01AM +0530, Jayant Shekhar wrote:
> Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
> vendor-specific VirtIO devices. This allows vendor-specific functions to
> share one VirtIO device ID and be distinguished using their vendor ID and
> platform description.
> 
> The value is proposed for VirtIO TC allocation and must not be merged
> until the ID is formally allocated. The DCP function driver should match
> the generic device ID together with Qualcomm vendor identification and
> the DT-described transport.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

Right. This needs to wait a bit more.


> ---
>  include/uapi/linux/virtio_ids.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
> index f9056af0c622..9a8b6a6a03a4 100644
> --- a/include/uapi/linux/virtio_ids.h
> +++ b/include/uapi/linux/virtio_ids.h
> @@ -70,6 +70,7 @@
>  #define VIRTIO_ID_GPIO			41 /* virtio gpio */
>  #define VIRTIO_ID_SPI			45 /* virtio spi */
>  #define VIRTIO_ID_MEDIA			48 /* virtio media */
> +#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
>  
>  /*
>   * Virtio Transitional IDs
> 
> -- 
> 2.43.0

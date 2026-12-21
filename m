Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895881;
	b=zWKRrdrO+MjcXzgD8ehBQlGiHtuO3GZ8imLj/BqsBEudmjrVlqmYvq74jKDi/lnDu4MC
	 HRmcSNj2cZmGb4Kaq9YcYC2M47TBsDa5KsVc0rmHkk3GnT4oezrEhyD2bvyrqtBe5ozXI
	 6sQUGUkq3y8R4Y9/E1Bjy04EY2yUy6nuYEmq6g2dttFP8oumju40l0MG5p1dx4L/gCg1e
	 V3QuFBvBPJuunW28xRfFLdGOqNf6lS5OhPKp4X3wJUz4e88/zaImzSxt+YBlCXONe6JJZ
	 chVVH0aqPLYZJA2PDaT9rz929mBTcgWLZAISsrvfD5zAhQ08+Aq/+9UptW79clP4DAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895881;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YTGFXf18tf6XoWZW2MpuKdbtmj9oVeJSKuHX7kdwTb0=;
	b=rZZtqPS9emkLIjfTRU1oGgJWxMMq/sGVjuEXT71pq5XVdKPnFB3v4FMNSy1CF6BFWZ3p
	 ZIMC0GNeaYpGPWx5wXNiwRNtDluvFB2JasJXlPotwwvzkkfKdfFAN3ZLpV3TyZOeZNUYz
	 ukgF46Kb6GkE63jwjKoyKCl6W93ecyxb+vtmKt1CxAL5lOyKXlKXJ29MehoWKQRolxyZ9
	 A30oUriHSDJlUKs+rDI0ZN3fzUUtJMQUPiul4z4EFcPvyJMVI9P38A8NyWS5TYoiGCObA
	 n9AXDo34MEG2kPY3cofQjRCivQ5/fXTRax6dNaiWeio9scr9Zst1pc8k11XI6DmAJpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRB1KPio;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF4E606A687;
	Mon, 21 Dec 2026 23:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRB1KPio
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90EB21F000E4;
	Mon, 21 Dec 2026 23:31:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895881;
	bh=YTGFXf18tf6XoWZW2MpuKdbtmj9oVeJSKuHX7kdwTb0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=lRB1KPioN0r9McxEbYnrmhMxE/lDb5e8quc9mpFvN6d9n9sq3ni4CnI1vCinzvFUa
	 U54KMn/ivug+Nlb/koqHY142EKAJi5pmUVSX1b+CvoMP44RUOTXtp+5v+ESZ86jH9j
	 OCBBBN/7qd0CnSZnSap3GeMnkISVS2lNyFgcP/8IMGD0yXEAf/9x6OyModf9GyXbUS
	 Aa5Xgttp+J6c/93Er6QMOeDhCri7u2cvaXTYD3fHd6cIBiPRIWF6eMCnG1k5jEBoIn
	 0uKGGPadrIMikXqvmCSZ++H8IhqXUbLKY6Kf7pMSqPHgJGYNMel12yUmRAeiiApKdW
	 lLe6Ia4sLopxQ==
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
Subject: Re: [PATCH v9 01/18] liveupdate: Export symbols needed by modules
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, Vipin Sharma <vipinsh@google.com>, 
 Pranjal Shrivastava <praan@google.com>, David Matlack <dmatlack@google.com>, 
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Ankit Soni <Ankit.Soni@amd.com>, 
 Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-2-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-2-skhawaja@google.com>
Date: Mon, 21 Dec 2026 18:31:14 -0500
Message-Id: <179789587492.2593083.9118556303236871019.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=382; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=b+IIW+fww1TH3iIYx9izF0d0BmbbDSzgZceTtPE8dWA=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKbbFwzuxJ63mHhXxZFmSpSTbslTi0HidE+sMs
 7c+QYbt/KCJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaym2xQAKCRC7dyhM23N6
 3qybD/9xHWcg/VKdH/vlTPiRNAD2JN8utOqP9Y/TksELYGahEts+DyHFWHEb7j1e3TuBkGH6oYI
 5L3b4G4zBgaJBU1XyhPi53Xl4x1j6VezIDgNfdFzOgsmaenJr1TK8hG6cTW+SCtpaHRxs97GyXH
 ZAQeUEU4FexQ7wJje/9kB3DykrosLA0mfWxN8wDQC7kdf8QfmUkr2XMkyFxNnTkfDc/O+NYXrV9
 25YBtTdt7VwnZvSW18XJjlALH04YfzIr/lNiFsCsWwoYB8lH9haXvqp8Nq7GBYKwDgPAwUfHFB+
 AxnIj1DuoZsrs40Kl2zsny/dajFvFgihOXFL0Nz5Yo8Qr2skBgpRYbg/flvcBGiUlifdAkHaeaT
 Mo1t8zLFh7IpL6IbGskCyRiWSQjbnoQhSxAfucfc/z3M1D7cEmmqs11Qx8Xy5rJcDAwnUffH0xC
 2tG5IfSm7ITpgfkxzBn82UVo07GGsNbnJkZEPWGKp6/TQ3xSp5+nsYJk7ItiITr8qxlj94lhDSJ
 T78+MTVl35k8BQjCoyPk6biihEe94ppgIcRdWRWXRajtYch1nsy1igi7CKPzNzBK+4KnslxZXCM
 2L8l2/CgsuvLvdNmH1UfPpy4IGQcYaYvplC4J4PvQgkexdUxhAkNSdfVWIJQZcz94ah/nhHVYX1
 KC3Pnoqy6cCS40w==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 01:16:31 +0000, Samiullah Khawaja <skhawaja@google.com> wrote:
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler() so live update file handlers can
> be registered from modules. iommufd uses them in a subsequent commit,
> and it can be built as a module.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


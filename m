Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.241.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797919492;
	b=sEC6GuWljycIiv/baIBYI3bhRmvHA7rneiuShG2BR3LujZkmZuCfzEyQgwLG8qC/4uIa
	 PHSDYtSkcQ7f8swmPtnVtnAWdiA+UV0JeEQdgFp15m3pOzQ1WsX8RJJlZc47CVTAVRu26
	 UgMrh83EknaHf5OQIcUvbzNZ6GCwBOJFM8QlGN15Eg67Z/0tgMDhn75nbm3iTSD4BTmO5
	 yb5Q6Acb/B2iO0T22I/ud5ugRPNF7sXg3UQGOtKtaAMrInotHyVfjLF6Eu6N0HP+B8puU
	 R9X/hC/99YbR/h3O7DqJ9kGrvWcVfH+XKyazV1/1DZWov8gxYzvocaj602+WkyrTv0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797919492;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LUyIXd5N3C9JcIADJwsHxSP++3yFJ2knpf69/cI2IzA=;
	b=pI3OE4fy6QFwuETLwZbN3iJHNrs1ZxEOayAb2vK1h26DYtxELRNG5ogRG5Yg6YKJegcr
	 R1zKbseiLI6o4qfAkr06Y9d4YGaJBFWLtMGXdcnLEB/EQ8RhKgd01HgvNL9Cx8ZgAI0ve
	 R6NTpFVUJ+6UfHLg+QbkjxEc7lCt2/Dgh2hfEFCuIFB6vwMdJhne34Jmnu20ju5R42Ezh
	 XDyrRah5NO6lTc3yu6bWJUwwDpkh0ThBXRAaMw01G1A2qJftvbJwDuhIDvGKtgSZSkiJ3
	 +SOe8jN6wGU0ZK5tSrKSlfBSNFLqEC9NG8w5A939vBuChn+1dUnBkMurIweEzS3YPLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=W52oa5zk;
	arc=none smtp.remote-ip=106.10.241.166
Received: from sonic306-46.consmr.mail.sg3.yahoo.com (sonic306-46.consmr.mail.sg3.yahoo.com [106.10.241.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D94C606A333
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 06:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D94C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=W52oa5zk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797919489; bh=LUyIXd5N3C9JcIADJwsHxSP++3yFJ2knpf69/cI2IzA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=W52oa5zkTy0Wa3b1lkB4VgzCUnil65atUX+at5s3dbrxPUCeqF3cHLHxDUmpIe5KlAPBwvpyxCP
 OuCfcpcFhgGgOGPCUh18ePBfBakfQV/Mam2pCCFWzfYd2SV7FKHIzclGnPSx08JoOzCJXVAtEQw8l
 E1yFXGwkntHZPRhHtqlNFI5B4f8tOXMqVUYc6C3hpvF6uPob5Kk0Tq5n5YC/aRZ/p22axSvKSSnnX
 FpiYILrqEtc/GBtpjvEGqJVAn9cGS53GNUvCDJRmOrwYQthJ48iPBtOorFRoxwDgEMbaXVRISE/Hg
 GvAJzzIVA5E+rKFHlJ/U5YBEgK3vrbLWMlyA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797919489; bh=/VZ8iJf7cwBXPkyBbTomqdydzvT4US5ZgnxRFpsoYzR=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=tUdLmOPqnPt/n5DQuJkgUvAHlxR
 cajywiHFZUz+90Vfox1iHHonVzjkulkTdiI3eI1jbJ8RxWbqVwyffbt9Yn0hKiQ3hq+3jSY9TGweX
 f4286zw4ZClVv2y5Wshn43fPgSomg/dIpr3pqIeSs4SFoyqpV2x5XlQlksBP42tH/NgXlZ3PnJJgP
 STbqxmE6iMKaiPpcMnwIHVDYCbL2iECBRlm38Gr+mFbBM7ORumgaqvlqlTxs46d8ojFO1RzL0Z/Zw
 I1JhvAXUmveplmz65EPn8ZDTNy2vWrF8Ff4vjtP3PckmUDfN18dcqR2N2L6AprrVbD50wo2oNhIth
 ipRZSWQ==
X-YMail-OSG: EgKH2rEVM1lKzpjrNC6rYyNXXq0s8JBzKTM6hRfNo8wx6lEEWZYogXyJ5BFz5E_
 0Tm88OnZ0XoRnOzu.ZAfHnja1AwfLflYHMKgw7fkFECM7tBrSnw30Q4lCNGOt1JmJGGfoQ1wBp01
 LCS7iY9BDyfm2H4ZHILvdjzlAfneiJqPOFiFglZU3OJ3OE5fQ4Q636YGnaWDyb0vZ5PCHkBqNk1H
 OMTDN3AVfkbUGX2l67AOxyPfXBj4iBQ4mUiUUeImHkFCube5hz97NKXQSf.FBMIb7VjSmWN0f7W8
 J6Ef51T97xXWUCR8EJ8YpFld2X7AmLoAzINCmwA.Hn89830RTFvH8dL8as_8tr5.NvMCDEmXN67I
 vmfWRW3VRWQZC3hTG4QoC2Hk7hc0wndrBZzMl_6S0Rm__NZrQzxyCPo3gEp99EjNurpzAuzkg9cb
 6_lDAyOS.azOmUo8XqL6UERN2XEvvaTBz47CnE1fq31BmhjbAQQiCk_Pp3BxL9OzPfTHf0IullNb
 HoC1nriWTh9TbZZLpG8dWPaV6x8cKQtSNoaof5ERkMaNUmNf6WvY2rMo_kd9OyCXqQyTiA9JX9Fk
 ZXkd8G0_yCRQ8njZCGfaJTJWbf1Pko2zzh7.7MAtn72tnrYdEHUzk4LcGYiF1_wrqQjqcbfEiCee
 I3MSi2MlhdNM5KwzNceovkM.F_yjPb.BaCkwl114ndpxxL9b5PFGnrNpEg13InY9PCkuOAlTM3eM
 IEiTsMBy8QB7Zf0n_E8lJ5XsH.YOsUHzCxYxL0kYpiDI0rT2EtV6Vx_GkXLscUeMmzyiHiUDBnNa
 a10u_KUH6swLxu9RYf6VktAgmp48WOf1etNWjIwTWI96Iife2P9S3o6heXd7ZX9pWNBXFUXlKUFB
 WenVsJdc7X_dGCF65bH6kU3ZfH3Mvqvc2QA_WkAV7iMH9QzqLzJTDEm9FFK_55xf1uqvCPSIhqNa
 l0E6bMK9U9fQFuTPIU.cpD3aVDez_183Vupl1IuHaESFw0ISeyeoEOboxfFaQwhC1umIkYgyLu_f
 C81Wxo5O6Dsl7oMfCAzv_qlzMCx08rUIXnTZnDht65w8zT0yh3ucJ8PQwL8miLUtfMv2nX3M9lPu
 hXZQhs4ZkNvYISyvPG2u738hMqIOYqLLk01YUMMFRAMpsIxW9jrFJ9hq946z.EbVEduj13XYGhk6
 vV02K7VQSaEP31IAXGNeje8jFrjObQ8XJsFd4KyhoJOYiUZ8oB9ngZti_QzskX_6MDdrusdaARhA
 8GUnWT.o7w0ZI3fUGlzcrl6nIuUZsAUBbm336CWKko98gju9Ljb_hUfpx6dRo69d8vu.2H9JajAx
 Xs.ae3mPKsAvhtVJk87NG0mz_TnKM2zrJDMzjvkw_fgN2b4Z0sa0WrP0Prhtu.MJpRLRDcewfX1i
 u1FlqBpBSLgeVlCEfGZPzK.PMOYomr.LToZbT9tsOWsxAK9qrCFp1aEEKyAwIb3Eon0fkbzrMMiQ
 BenG8rMxV1_7E5QUGEvotrOSfKI.czGWqoLf0t5OVdK.oiyeNiyfCPHDYJ88UlxLnoroH.2YmxRB
 qGKq9tgGSbomod4mnZnpIh0wbzXk2eNfOURszJEnGbWPTWqVGbaHTtAjpeOTFV8eMIdyVdNZyDy3
 _XsYMc8pgWWCkNvwbnDnDc.qq0jskgGpAvps7JPZ2N2PKqfafDCf8_hE1UGhKE_Y1LfYPOvSNCHL
 HOGai1cZwJG5hOaWrOpZI18EPKPGhDyb2V_JMhhghI9d818bBbeJt736p.LRrk2ytD09qKTRYvUd
 QPvo4FWCOPlJEUsoiE6lhFC.S36Vwg4F6h_s9pdhikPXhgy0MZ0gs2HeIvpreww22Dx0siwZpqiK
 1H1qalgbqD_wwwPg677Gt2fwHYzBY_TWujdRo_yN3BGOQadbXF4ejGosnmyiYO3aFIdRS36PucGf
 b2l656Yi2xcTRQZup7zrXxWygWsE5TSi6tz96weZfBg1WxzXNCaqGLwxWHCte8fxiTDNCI8hL.Uw
 8qEn4urXjGZOJJEspBghyr2iP9hQYWwBzToHXVz1NxTCuFt7xyW1gp2jAhI_NvTsoIp1mjNIV1yS
 _gI6yVMIYx8tmjl0N6mUdEZk.UQY4Y1ongeYPFxheSavawmwLtmHF4b1kyCaBTQZR1qfsxzBUAyP
 f1J2ga42REj7vlwPrBJob5Ti.I9Oey2nIpmsnzIbP_J_YpNVXJ0ikekPERd8ByBCiPohN__Pe9fS
 5QOO_3yqaWCvxyJJhR0Xo2DLVWvQimTLh5XS06dan8Cw5ZV4CUIQaGIVykvK9gJv1D9WivPrV21W
 8W3yM2OGMqXcY96LDaDQcYJQCXIeQ7cHc0CR_ZUXF
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: e1d0fcd5-045a-4e77-bdfd-c6b6751ff35e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.sg3.yahoo.com with HTTP; Tue, 22 Dec 2026 06:04:49 +0000
Received: by hermes--production-sg3-5ff9d6888d-6r2wm (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID fae496711518836824d7d5794d5230bd;
          Tue, 22 Dec 2026 06:02:48 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Yong Wu <yong.wu@mediatek.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 0/4] iommu/mediatek: Add MT6983
Date: Tue, 22 Dec 2026 11:32:36 +0530
Message-ID: <20261222060238.34499-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c742ec86-f7d9-4e5d-8131-e30034332af9@kernel.org>
References: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com> <c742ec86-f7d9-4e5d-8131-e30034332af9@kernel.org>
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

On Mon, Dec 14, 2026 at 09:09:44AM +0100, Krzysztof Kozlowski wrote:
> Any reason why two subsystems are clamped together into one patchset?

No, only that the IOMMUs use the SMI at runtime. I'll split them in v2.

Best regards,
Venkat

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738395;
	b=w3n5sIeP6Evob50MtfpHDS/+n6BGETNQGfgTn/u3dRB1pg2qOU8pM888j/Mkv1pjepmo
	 +NULpFHpy63qtn3WYrvs+ijEVBKaPp7MYiX32N3CibRsgDRrjANH3cWWGDJXCR7VFhvv1
	 oVZ1i6K88PtANKHCWyqVRKvyCYKSQ8pxpRQBeRzdYSgsW+R0FzCMcYFnURohHA+aCsP6J
	 XqG+7srOaDFSgxJWtT+gfOE9oEaxMW9fx9bFNPBl6KzUbJwcHzXB6G/PXWkOnFaKI9wJQ
	 aZ7EKjZvjBJdPlLL8A7/Ez4WNvkl0R9naom7y/ZIssdJuda8CUnIsJAGHA1EZdSJYiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738395;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=5ZTqpyp51C6StdQ5suKO/EYoZtMvO8jJlQ052Xo+2P0=;
	b=jfCrTyrr8Qpu2x9smPxgGyhNtf8UvukVfm0GpZM5TIi0azhCFt/u2ieR7pZBiWHLE89n
	 1R1AnZOBV8WQZNCtJQUlpY4VeZR97FbTsrQsRjBUXbD92YCSs4rqbLvFuWnE3e8r9SfU5
	 oV/zS9UbjEPOrTUL+wN4R3Z/aqaPw5IzcfRYEul3R1Lb6tAcoUUD88DnH3WCQVEtEuKPC
	 4pbKShQ12W/32Uv/P+Wy21Y1tjSfl72xFzi5GgilZ6XOx5VlmJiRIotAoSH4ylfAQri8v
	 KxRWq3EoAZ5gFpa0RN3c3I7imfJ5eFJFEODju2a0OMVatiy8Z9s2q3sa+fbSpVKxznA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wVOMpwCZ;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F290F606A31D;
	Tue,  8 Dec 2026 13:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F290F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wVOMpwCZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=5ZTqpyp51C6StdQ5suKO/EYoZtMvO8jJlQ052Xo+2P0=; b=wVOMpwCZtVzoyYxMuCZ5IHe3yB
	EIZXdjy6fB7byyZJcm3UmMiHc8LmVKcmh+J3sb2ca6TgxE7mb6jM1YreMFFRD33/M5O7nN+e6sa/0
	MeZHQ3VH0YVip4eMihFFl5ci9DWinwKw8D3WTaBT6W2DASA5tR1jqR1NV0ZZb5wvFb6ZHk7yJ4qRC
	PoIJjj8zpO5cEAzQrhq5W6VcyrymvLCgEK2AEfntildqedh+lyeVBY1P1LFE8D4m2rZ5N3DoLvd3U
	1SttbE/MyFfb63N9FRy/qqlif48DllBwg02OHFn6LPTQyp2g7Vz1ACt8KW7HHwJUUjKvVwqgV5+43
	/HDS9hhw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: tomeu@tomeuvizoso.net, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com,
 p.zabel@pengutronix.de, ogabbay@kernel.org, zhangqing@rock-chips.com,
 Jiaxing Hu <gahing@gahingwoo.com>
Cc: ddrake@baylibre.com, royalnet026@gmail.com, sidong.yang@furiosa.ai,
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com,
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com,
 diederik@cknow-tech.com, alchark@flipper.net, leonard@lausen.nl,
 vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v18 3/8] dt-bindings: iommu: rockchip: describe the RK3576 NPU MMU
Date: Tue, 08 Dec 2026 14:59:25 +0100
Message-ID: <aR3EEzopQRWU_vwFSHrqIg@sntech.de>
In-Reply-To:
 <f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com>
References:
 <cover.1795478392.git.gahing@gahingwoo.com>
 <f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Dienstag, 24. November 2026, 01:01:38 Mitteleurop=C3=A4ische Normalzeit =
schrieb Jiaxing Hu:
> The RK3576 NPU IOMMU is compatible with rk3568-iommu but needs four
> clocks: aclk, iface and the two CBUF clocks. Without any one of them the
> IOMMU reset fails and the NPU does not probe.
>=20
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> ---
>  .../bindings/iommu/rockchip,iommu.yaml        | 26 +++++++++++++++++++
>  1 file changed, 26 insertions(+)

I think you might want to send this separately to the iommu maintainers,
because I don't think they'll find this one patch easily in the big series.


Heiko



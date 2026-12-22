Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930040;
	b=IE93tX7qMsj/jIH/AfoNoWxYxjrKcpdjEiA9/9VetdrNitaTNedYaOHUyOErfKcilBCL
	 Mp3uqCrFf4QSvi56MIGab3G6HE3G5jlDNNcENNrOMbTnLubMy9vGe1lbU6EF4TuuvZ4aL
	 T768MrwxRGKgA/TJ5xhAzwP9xZVaIKBp9JvqT4jO9+YJTUPtfMzDW9wbHfrnQYAmo9yNd
	 f/XMTsnUBtnrCOnHdMfUM4mx+FzOjmCXtQSW4zJVytNS8g7j7+MmqxHmJ28tI1R99JuSH
	 XA2N7lpeznHn5WxOyYRScwQ2kL1fqjxGITIb7vbLf/7m8ERKxeLLN3SwDCch496d1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930040;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=AQBcJGusWw8pm5DlorClRGN4aAyqXyMgDkzE0gbntww=;
	b=XrL8egkVYMQwTUe/WxohDExuxe8O8YKl+2Ymu+M4spcRx4dutQogDVOb+ZmRTfMDxdoY
	 /tgXBLKZLAOAUSvjVIJYT77wGroxST5xA1GqyoCqEDStiO5fOmItw7kND5B/c9wuJz5ap
	 GkuIF39jQJLNF2oXv8Evwb54EEEede0rTiCx6s15PhhcI8o4S1ogNd/ypgf1ors5rKwLR
	 Juq4zpiKpRy8UYj6co+ovuXYyDTAeG9KZ1pAmA1gsNUyAVyTPLjeAYBwh6K7CrtqzS8Es
	 61sfk9Hp1Dmkn5Ht29yed7F+XNM+zwC59fmyWsbpDqv02GfPWWXqZ/F48BfsYs0vN7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="Vxr/qW39";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F55606A31A;
	Tue, 22 Dec 2026 09:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=Vxr/qW39
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=AQBcJGusWw8pm5DlorClRGN4aAyqXyMgDkzE0gbntww=; b=Vxr/qW39XUyvVteqzulRoQFbjd
	EmcvuuQSGj4up5nvhJE4eN7UEQUrXc31Jggq7v0xS9arq+zBkfAsQsucVaBokpoiM4S4+jqn44D5J
	k+C6q1/HhyUDty2AiTF568XJE4/7dm4mPGQl+k9UKy7jfSN1cDq8UOPbJdS3jhcAtQ5Gief5QVGeK
	O/x09pagwT6St7948yJwCvr+/bWlmsHA0ZuFq81QjQ0QIE3bvuqQivARqbRy+/rFt7MezoORoYDPa
	oXUQfiFR8VJNfVNuKJlUoybQ3waRodetxIaNlj6Pm1i/kA8mT0RZe+qCiioUndqdA6aiQ/ukNzcEn
	JZm4VaoA==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: joro@8bytes.org, will@kernel.org, Jiaxing Hu <gahing@gahingwoo.com>
Cc: robin.murphy@arm.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: iommu: rockchip: describe the RK3576 NPU MMU
Date: Tue, 22 Dec 2026 10:00:39 +0100
Message-ID: <x6vCvcDSQ-2zSe1plZxVHg@sntech.de>
In-Reply-To: <20261222041731.2543354-1-gahing@gahingwoo.com>
References: <20261222041731.2543354-1-gahing@gahingwoo.com>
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

Am Dienstag, 22. Dezember 2026, 05:17:31 Mitteleurop=C3=A4ische Normalzeit =
schrieb Jiaxing Hu:
> The RK3576 NPU IOMMU is compatible with rk3568-iommu but needs four
> clocks: aclk, iface and the two CBUF clocks. Without any one of them the
> IOMMU reset fails and the NPU does not probe.
>=20
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>




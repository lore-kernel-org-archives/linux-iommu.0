Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173311;
	b=SwjumH/hFeoDiTfqmAnvTr600iV81zDUoFhsmtmWAUTeLFUM/n+Rg5BlKuXVPlO/Vt1r
	 n6MEddkLmJ122QbeqpWNZ02zQxD0FxQ6xaYSpMClQYUGNRMYvFs3zX/HzAkSH1Cp2OaJx
	 EYrvHbXjDGHvlsi3x6KkPHvLReuQ+V+UxVDE/SvHuy83H3Z0TbO4o3fyAtINdQot3VsXG
	 F8nBBGmXuwRUP7p/E286EHrZU12xtTHdAJ1xHR8KcztsaBDCPvOI19dVdIKRkcZgz6hD1
	 IwAS7vGEuwsoUR/8ZmkKykMmF46B4hZQRseSH4S8zHL+DKz9k/nLo/CMmEEa8QGGhkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173311;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=C0op+Mt0+sqCBMKAp/oW4VzkjIFuo4OD7FtdpeeNsMg=;
	b=IM7LS+LVNq3LF5NRRZQ5QRQy0tEV7DNXJ84t90w0FsTSsTYk5jrUByugjKMRUHqJj6/x
	 fbaRvg9lZnST85Kf/dRUoP86xEPiKz2UlquYsp3Z+SCL481ha3Ymw8QO5+DnPZ9Nkds9k
	 iRfJyaqyuaWkaIZy6WIa7rkSkwfhNQcEjqTCxeRksfbVwxlBUqtEZenbcq8JUL7n31HiD
	 m1TlOvmPHwdERk2FckpUoytJSR43+xgLZcdSIOkPIbJGGpiDWc7ETtYuZ8/d38f+Fcz7g
	 vGJ3lT8GtnYNVUgj3uP068kqZMKoxgqMlo1tiv/uYggLPJ6yhsPHc8HA1eDJR9Vxi3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=jhHFJSzM;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EF6606A327;
	Sun, 13 Dec 2026 14:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64EF6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=jhHFJSzM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=C0op+Mt0+sqCBMKAp/oW4VzkjIFuo4OD7FtdpeeNsMg=; b=jhHFJSzMjsiJ7Whw6TYkHe8AUJ
	T/+HXLAlVvYbt9w/mo+ddmUinAKPWyV6SdOpw5/YC+x/VitG5G1yxsyOiUOQnSV1OJpUfkncSXhiD
	qe9/OnG/uMXO59FtByk88w82hwJwksGaMFjxtIRfM0oxhR5djHXweQY4Pbl1QEECAPTI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xcksF-004w6M-Mh; Sun, 13 Dec 2026 15:48:27 +0100
Date: Sun, 13 Dec 2026 15:48:27 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Alice Mikityanska <alice.kernel@fastmail.im>, bpf@vger.kernel.org,
	Tariq Toukan <tariqt@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	dtatulea@nvidia.com, noren@nvidia.com, netdev@vger.kernel.org,
	linux-pci@vger.kernel.org, iommu@lists.linux.dev,
	torvalds@linux-foundation.org, gregkh@linuxfoundation.org,
	Jakub Kicinski <kuba@kernel.org>, bhelgaas@google.com,
	robin.murphy@arm.com, Saeed Mahameed <saeedm@nvidia.com>,
	leonro@nvidia.com, Mark Bloch <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
Message-ID: <d12c2772-df24-4699-9eb4-6f68830af92d@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-12-alexei.starovoitov@gmail.com>
 <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
 <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com>
 <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
 <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com>
 <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
 <DNJ8B44JLISI.1RNTU4W4IHU2K@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNJ8B44JLISI.1RNTU4W4IHU2K@gmail.com>

> MTU change is already there. It doesn't reallocate anything,
> since rx buffers fit max_mtu.

Go look at some drivers. Most don't actually work that way. They
allocate buffers for the standard 1500MTU. If user space asks for 9K
jumbo frames, they allocate new buffers based on that size and then
free the old ones. You are wasting a lot of memory if you always have
9K buffers on embedded systems which don't often actually use jumbo
packets. Maybe in data centre class hardware you don't care, but that
is a niche. You need to show your framework is generic.

> Ring resize is not in this series to make things minimal as I explained
> in the previous email, but since you brought up it again...
> I found an example to what I was saying earlier: "It's hard to test"....
> i40e allocates the new rings first, as netdev driver philosophy demands...
> year for nine years its ENOMEM rollback could free the live tx rings and
> panic the kernel. 
> Commit 4957f668681a fixed that last month.
> And i40e as bpf_nic would have prevented the crash. See?

Good. This is what you need to do. Justify your solution by pointing
out real problems it fixes, or prevents from happening in the first
place.

	Andrew

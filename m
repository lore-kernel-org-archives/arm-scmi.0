Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206862;
	b=G49+1cdjyselDIRRP9gjusTJRloLuHcLmkth7SzseY87NzVVDht8Ip+gPzS++FL38REh
	 OBq0+jw+99IOjYvKTHjQzmGfR4e0agN+8xEYU7bHVstp5HMX5/pDc7K6WIyi32CZffK99
	 uzjesqEgXnU4v0gQWZnQovzI98Fv2w0DJd6l1K/b7Ax9BSz2gtUBGP8GjhNMkA12+m8BU
	 v3nQCRyG0YK4JY2tASZqeavfZhHG14h/3+4+6uUCesnaad6MP/LCHQIaLaWNnJyDYwd9N
	 fSwSUTIE8udIUR2y6BOwpsdds10YcOAz8UidHj2YTCNm/YhLlCWjLnK5atwcaLcUCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206862;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eVVUVYvXSNeWTW0vhBtO6sGOHlVCZiHRbSfhme3JCDA=;
	b=oBcJ2jO97ve+w20Yz3ADRmQbl2kR1jrCDQfA0M/XHvn9F1yUOluXhxGuTzvulvmt1D3d
	 pjPJ4mqe/t2VQii5h22A4n6FhAI6BswJGAXdeckrQzUUoxXRic4MuMMdTrkvgp+z5Rclm
	 2UR+TSuJViIwJ023JbrkGCE8Pk/DN6UjpWw6OehCBnuC2vPj56LY/DMXpYEMZ+CzzPyoV
	 w7LewZO98jlXsZVenkQX5EUhsBE25Sl0iBYd6Cfopb12QHcEKUo3cWSdDleQ9l0RYMkuR
	 vO1hM63kgAWAO6ywrsPYYUvARhniEVzxpqCZ/dx2dOHNUCDCwaXOQ6qaF9OmAWR680g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Xvo3Lgb0;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1BE606A31A
	for <arm-scmi@vger.kernel.org>; Wed,  2 Dec 2026 10:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Xvo3Lgb0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=eVVU
	VYvXSNeWTW0vhBtO6sGOHlVCZiHRbSfhme3JCDA=; b=Xvo3Lgb08wSskiuKYyFN
	iUpuFErt/jWJ5DDsn6x3TOShffmrK7DKW+BFAt+qcvx9Z0P2nKOhS6vz9NrV18p6
	tvE2xbzAayRRwsIPC55iIFYRaTRBurytOl4JxXe1pskIpWnYCKGPkIB5pY/JZ+b3
	MlpnsYgX9CLQEyF06WoKdX7VOZXyM3jiO8wJ4aCQMAe+VlVPHFL9mlKio6V8nWbx
	uvM8N50/Wjg5603HviPxH+j/GqwAjohgvVF+Wtr7MLtgXD4pP3tngrhrhUUClOpq
	keFRaIAUJPIO4MR44tlW00cQ2YFz7rmOrzLqaFYYwZEW7yA1HbWNfgbUoe/e0Jx/
	LA==
Received: (qmail 702745 invoked from network); 2 Dec 2026 11:20:59 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:20:59 +0100
X-UD-Smtp-Session: l3s3148p1@VHvF/6Nh6KgujnvT
Date: Wed, 2 Dec 2026 11:20:58 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: Re: [PATCH v7 12/14] pmdomain: renesas: r8a78000: Shrink IDs to 16
 bits
Message-ID: <aw_xCrr0xcbaifXL@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <ee34f3e1714fb4f7759d07e33a9433db6f9b44a2.1796043912.git.geert+renesas@glider.be>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ee34f3e1714fb4f7759d07e33a9433db6f9b44a2.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:43PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Reduce table size by shrinking hardware module IDs from 32 to 16 bits,
> which is still plenty.
> 
> While at it, use u32 to store of_phandle_args.args[1] in
> r8a78000_mdlc_attach_dev().
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205273;
	b=O6TNxsF5jAMWlRtgJoZT1Nm+o+UqBdkRldPhaqmpxPyutwo1qg+Qjv6WOG3hkft48FY7
	 HikKRN/BhpgxHOZQqHPNukSgFHxuHS3DtVrV8Ztm2YlipQ6ZPfXjCbl+jQDNPyE2kUFoU
	 sALd7fb0bYsFdq+widBXQjeP3Qfsmv95Q8aKjvbM16sT0T80CR1Y5YT9J2ipqszFbNg0+
	 vs2O3RrCwP6q0yRoXuFaz7rKLA4PttNq4s8aNSY7Pl0zu5Y5oqY0G5NPKP0pBJtHk+RU7
	 1RtKwdtq4mEV+TYUnTrZ1QksBsudUhbjFcKGtB+p+NLOP9DowlLT5NTGOxbB1mY16+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205273;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VRiXahf4tAglsl6f37Q09B/0wa36jCqZupbIvYEP1ws=;
	b=fYxMJAeGow8826tsmAzN/Lmicu1U46cbKVG58FObBJ5M5+Q9yEXihma0h0HiVmGdQTD3
	 A6h2IETQXh8GSpWcVwXcQsBvoD8XgUn8PB6o4scxlowiCiMrKIQsq1VSs82ZkuGX/DmFn
	 fi9T6KwPDq79HT5HIJfJx/+ELKsLfFVaMIktYb64yggmW2NofLeNineUsoUCfLrrGtEen
	 f94ghBxKJiyU9aDZjpSLpglJHNeZRBS6MchBVMWR0OAUVZnKzVzzQEpPalVxEbM+LMk07
	 Ygxef7U3C5dh+OixjLVY8FyyV6g6DOquZDudNbnbSXXXkLzFb8m6ARMWH9JFxGGlR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=MHEOBl8D;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 957D9606A323
	for <arm-scmi@vger.kernel.org>; Wed,  2 Dec 2026 09:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 957D9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=MHEOBl8D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=VRiX
	ahf4tAglsl6f37Q09B/0wa36jCqZupbIvYEP1ws=; b=MHEOBl8DDkw7lBcgaQlB
	Wk7caUTO9PuYO6DxWjeEHpOl1yLfaWGRmk/E3ylAblM6UDMnJLfaRG/njyrBrata
	UWJVdTPPw889ZMqRSqng6Agf+UCu0FReNSWFNsNmWlTjGELo/zFy7TUREskTc4ju
	QTx+S6mM2BqH+P35O70+4kNkzoqADYFK/isA9qw6IOJzDep2ePWCZ/1qWhNaBe7W
	K5Ld5VTRtYerVrKJyetnXaWPOr+TjhfBPKkQx1bWQuSel1Gv8kiWN6CyGsvHLr2F
	9bWAFrzL8gfiwbDx69f+o7nHx7QPOm69qKPuV0LTTwtot8Pt5gG1MnZJUyyaa8Y5
	Bg==
Received: (qmail 691035 invoked from network); 2 Dec 2026 10:54:23 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 10:54:23 +0100
X-UD-Smtp-Session: l3s3148p1@ezOwoKNhaOYujnvT
Date: Wed, 2 Dec 2026 10:54:23 +0100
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
Subject: Re: [PATCH v7 08/14] pmdomain: Make genpd_get_from_provider() return
 -EPROBE_DEFER
Message-ID: <aw_qzy3zrQykepl1@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <7fc4fbe94bcf7f5c7ae2833d1e9f812267ac23af.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <7fc4fbe94bcf7f5c7ae2833d1e9f812267ac23af.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:39PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Unlike provider-based look-up functions in other subsystems[1],
> genpd_get_from_provider() returns -ENOENT instead of -EPROBE_DEFER when
> the provider is not found, thus not supporting probe deferral.
> Currently this is worked around in of_genpd_add_subdomain() by remapping
> -ENOENT[2].
> 
> Fix this for all current and future callers by returning -EPROBE_DEFER
> instead, and drop the no longer needed remapping code.
> 
> Note that other callsites either don't care about the actual error code,
> or propagate it up.  The latter (e.g. of_genpd_add_child_ids()) thus may
> start returning -EPROBE_DEFER, which should be fine.

Not only fine, but also consistent. Plus, the new code is easier to
understand.

> 
> [1] of_clk_get_hw_from_clkspec(), __fwnode_reset_control_get()),
> [2] Commit 18027d6f392ee8d8 ("PM: domains: Make of_genpd_add_subdomain()
>     return -EPROBE_DEFER").
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


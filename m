Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206326;
	b=3GsDWnqMuD1IBKrRV1Tb6seJkW3WxtDHtGcsm+lK2EjtnKToVbUFdQhz5ybQS9u6e5LV
	 7i7/xZy4BnlHGtyvpQIJjfPojWmplJ5eXLkqmBO41JGGY+Sd36j9wVLhc6xzR4cpJEnA/
	 5pyifN6zeJFht5I+S6F9EMPVEc5/7EYzvbGPdz0x8mPpYK4hr/mbjmcCZoJvsMSSKcM6D
	 VH6QHgInU9D2OCDyPtmsc6MJw3APZk31brkAiC+OBwQWbzMKBXjFfRGJHC9SvxaKjaEEA
	 kJvuwXB0LVEieEpvlFbKP65inyjC6O0SJrspkqcxQ/r52bUPgKwxOvg9VkIxv4VSCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206326;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MzeGJkdJlwBLzzJHx0S66rVGOeBJjmOjqB3gu0YzBeo=;
	b=eRjbY6R42YZEMWIClfurOXaNtyjf1CFDpYhBJpp5cXiBkIi9mHOlDXl0l9nFN2PsOPEc
	 8LtY+59A6/7yzdihwddQvqs5QLkxVDtrRX8cHkBzkLF1+TJGFfNnPYMzNIdbNM8N0b7/+
	 LPa9C5vA7RXXcsmPtvde8G7CyWmmpYirB6Nk/yBHP74u38cyH47RihO/rrqhSqf431CLu
	 gAcroyer76GurEglg3/v0dF2BEuPY9egGH7vCuMDz2pqQ+gWqE8YLPn40WqIj8fKO87eu
	 gLk2/VNrd1k2wfxkH7STu8WG/EiQiqg/tDSvM5Bnl5eoYPy9pjNqIml3kOeL09+xSjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LbAEQF4z;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8065606A32E
	for <arm-scmi@vger.kernel.org>; Wed,  2 Dec 2026 10:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8065606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LbAEQF4z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=MzeG
	JkdJlwBLzzJHx0S66rVGOeBJjmOjqB3gu0YzBeo=; b=LbAEQF4zO0kqUJprn/Cq
	g6HpMQUJIiFOsQES5WKCDPo6uh3nNHrcgpBe2hbNEePYht4L/nyjYNWGLnc4bDuJ
	Memk8fjSC+VDXRMpf16PXf5K/E8Tl5avXUfIYOCjti7eIqLKNGTQy0mtSkzKadMl
	4miU4pKx8RGE/BhDAe5KkaouW3J8xS/1EezTTdvpGHESp5Jvp1cV18cuJIf5ukhY
	63Ikm6yT7SRGp49tfpnX/oOVuZnbrF1TR6/IlW1CAKOJxnN1mAxPRKEPM7AJURXE
	k0I0egkSzzW/uUrfNy+6ZSfKmXBls5huCDduTU9P+If3lMj3SBQ47o6AKAlM39Nb
	eg==
Received: (qmail 698775 invoked from network); 2 Dec 2026 11:12:01 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:12:01 +0100
X-UD-Smtp-Session: l3s3148p1@+zO936NhYIIujnvT
Date: Wed, 2 Dec 2026 11:12:01 +0100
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
Subject: Re: [PATCH v7 09/14] pmdomain: Make genpd_get_from_provider() public
Message-ID: <aw_u8WmoYpQzlk9A@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <f331a6a00ba13d198bc173f2cf1e67d8b18d747a.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <f331a6a00ba13d198bc173f2cf1e67d8b18d747a.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:40PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Unlike the corresponding function in the clock subsystem[1],
> genpd_get_from_provider() is private, and thus cannot be used by PM
> Domain drivers.
> 
> Make it public, so the R-Car X5H Module Controller driver can call it.
> Add an "of_"-prefix for consistency with public genpd function naming.
> 
> [1] of_clk_get_from_provider().
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>


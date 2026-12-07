Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684157;
	b=go3I9EqtyQJBiuaEcV6KpMfp1qojVQRw7YjIQmrdFyDbNsuB69rGZow4r37f4GRPXjxj
	 qnr7FgqY+PF5Fyv5sOMVZqI/C0EocxTMHzhaT5bjMFLsJP3ZI3Tzd2/W8DvcVuArgWoK9
	 p4KGoHbjyUBCy4s/wTE1EP9afTQW5/dARI8TtUYkUmYvmPsQm6qS1FGPX/LrkEyaMVLhL
	 8Rs8obl96xt3cgnEH6GjLXyzOgJavLw5b06vPYWyfPCAWtLNZbkSN6+eoJw/OOaqAMd67
	 buuCLSy/i3CDIf6lG4WHo6ivXIqTZstWwfrImhJd7ZohzH1amDABPaxhy+umAJGVG0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684157;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0LC08Rq5PSrhhWDiJVHohK0UvIZWgezP+0NzjgyQ5L0=;
	b=rIZyIZ2mmIjY8y8zkBa1i6ULCi+QZMwwMqmMNWEGk5QIp904miS8GfiMUwt5JmUeeiGI
	 iDdLX6f+JTWeXKwybY4stETtzaMHFekZkwguck30HZq2fPCQmCZsTrzIa04yz1/eDFkRq
	 V7txpeil/cFAFYjHkGjDoMhbIAruLqIq4FXLhEsWAuz+IpBGwUf8YPyRql7vIh9JworW+
	 zY4HbG1U63RD7yBZeQ0Zc007NxDqLay/lqBOgwTba5GwcCt33RjPTAo4EFvNi+wCdUIAt
	 pToRituksFnja4b5cbQlwzM3kz9JAX6SzDJ+ci9mbgb/Ejjri3fr8CPYkL6aUZVTdfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzkEDsYb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C47606A32D;
	Mon,  7 Dec 2026 22:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YzkEDsYb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D78C1F0093B;
	Mon,  7 Dec 2026 22:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684157;
	bh=0LC08Rq5PSrhhWDiJVHohK0UvIZWgezP+0NzjgyQ5L0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=YzkEDsYbabMiDXr0u2obgHxEGUG6Xa8oIS4CMtR6v7t/nxbc12vpvV99iamWrQLqm
	 IDzwF35132WWdGbpG7+9cSYNGM5+xvEqljYMwSEy/wkffDuL0o45IzrPSv6lZYpr5g
	 ARRSqp1pIwDrflQuZ7BIDUS6znt8ZkXkA120IAfNf6wDuX8zlu1U3n4sdlTkr8/vGY
	 fZueFwdrZX0hiFUc2BIdKbYPsEVUcPXoDR7hmVsMC2NTwCFwzr4m+krEmW1NLCeemJ
	 BV12S56rihRUfei7Qb8/LDUaySa16F+VayM88sgHHnnPuZkN7Zj/DDy5sshQn3HlgR
	 rl//RuEYGFKHw==
From: Brian Masney <masneyb@kernel.org>
To: Sudeep Holla <sudeep.holla@kernel.org>, 
 Cristian Marussi <cristian.marussi@arm.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Peng Fan <peng.fan@nxp.com>, linux-amarula@amarulasolutions.com, 
 linux-kernel@vger.kernel.org, michael@amarulasolutions.com, 
 arm-scmi@vger.kernel.org, imx@lists.linux.dev, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Sebin Francis <sebin.francis@ti.com>, Stephen Boyd <sboyd@kernel.org>, 
 linux-clk@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
References: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
Subject: Re: [RESEND PATCH v15 0/2] clk: scmi: fix the i.MX OEM spread
 spectrum configuration
Message-Id: <179668401746.43109.14501701757103062189.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:53:37 -0500
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=815; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=qQFVNBbH8FVOMoeB6oYyePsCdIZEfFtp7BlDWbBkK3o=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFLctOPXx/1dLMeF3vx/uxryY+PyV//9cd35Nbk59qL
 GI0P7PgfEcpC4MYF4OsmCLLklyjgojUVbb37miywMxhZQIZwsDFKQATeTuN4Z9Fd7Jmj1/b9Lnf
 1R/EiqzyObDky6UPNTpu0ptd5667HsfO8D+X26ygYatAAq/xdQubwtypu02ajXomXud3fDPv4LY
 GM1YA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Wed, 02 Dec 2026 16:54:25 +0100, Dario Binacchi wrote:
> clk: scmi: fix the i.MX OEM spread spectrum configuration
> 
> This is a resend of v15 with the collected tags, no code changes.
> 
> Patch 1/2 is a fix for 7.3: the i.MX SCMI OEM extension converts the
> spread to the wrong unit, so the hardware is programmed with no spread
> at all for any valid configuration. Patch 2/2 rejects the
> configurations that do not fit in the OEM fields, instead of silently
> truncating them.
> 
> [...]

Applied, thanks!

[1/2] clk: scmi: fix SSC spread conversion
      commit: f47e2e0c8aa96a66d7f927b47995d88e7ee941e0
[2/2] clk: scmi: reject SSC configuration out of the OEM field range
      commit: 8cd886f07bcf3af7b5914335932885156f75069e

Best regards,
-- 
Brian Masney <masneyb@kernel.org>


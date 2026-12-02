Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204301;
	b=zaHwhSOUbDAa8ylsIOwOfWX+kf87VuYrYzNATXGDhRt4xqyYtc26N6Mv/9a8bfTndHyy
	 6j0KHsAPS0tXLd9RHML5ucDUkYvMnhNrAxw1+OJe35SOow7yc+DLN+s+tSr28rEmSUBhj
	 PyaQPehHEOM+2gF0hc0ai0ZRyEe/rPStyVw6eITrx7dv0N9kwU4U+p7y483QAjlM/89pN
	 UPD8UgHShxapPRFcMlUZWRn/5eJXEFMCkz4YS6wdy6i6DB24VqSoawV0MP8NtukTgvQNG
	 MB3Sh23j3mzfsy24Pp3YUuC6WWWuLMBps4EzgCcN0kaoJJWnt3qRuU5XTtC8Avglc7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204301;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CFRx1l3vnsWzwjr8UbIW6qip8VMjinqMNK2I5WR6Bg8=;
	b=xMJiFufchKZlwO93crywpNgPrGsLtwG8DAJOMsnG3iD9o+ZrLplVif6upSCjwVG8Zpge
	 vEkIuF5OQyTSEReFbKg16ivmUBaorSWC2ZgbALavy5oFMfcuoWZBKLgYOP9zQeddll+57
	 vPE0Z8j3yYZlSN8r8O37BnozSYAHk3Jrzlq9MJRrpwDBuHiY0Kv5Bndx4sq75hMB6QLdB
	 +fDfVICZZs2cnWORopZ8EzGByVVVStg4LeufsHBQCWBIDVrzxmnVHJ7pAFrveg92Vlu06
	 qDEI0ZIoKTbRmILkppUwQIe06duhce5JMeg+RkJwyn6YfTt2/ZeulUC/1b0rKx41OqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=XKYziyv4;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 390E5606A32D
	for <arm-scmi@vger.kernel.org>; Wed,  2 Dec 2026 09:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 390E5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=XKYziyv4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=CFRx
	1l3vnsWzwjr8UbIW6qip8VMjinqMNK2I5WR6Bg8=; b=XKYziyv4F4U6sjpYWVtr
	K/M0Bo8/H4XrmOAsAPH8wkVmRm0t1d2a1c8V6MxtRKtpAMNzbkzzcIvZYxCKT69W
	9csgPoLzdxzk5zLJr371RBSBfqHkVUt8G1gYOCH4x/xTSpQWuLa5ip0a1r16ctdd
	4JskcOKBengT/arKuUHmCm9ZoAZ/sOvhQR8WtTN2/UZjzWfLq3pWQ8112RbLYyI+
	vaYGXZE4mF/+HDzyhbCEsaNM7VVU39U66wjLZkfR9Vwzd5lfflJCGQC/5lA1TtQa
	MKRtxE9qpW9l6Ic3UbrfQO0KCk8BKFnfTMPd4TZLuJKEp/OA9BTjvrgdkGvCLSVW
	WQ==
Received: (qmail 684575 invoked from network); 2 Dec 2026 10:38:17 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 10:38:17 +0100
X-UD-Smtp-Session: l3s3148p1@fDoWZ6NhwOgujnvT
Date: Wed, 2 Dec 2026 10:38:17 +0100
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
Subject: Re: [PATCH v7 04/14] clk: renesas: r8a78000: Add clk_hw to clk_map
Message-ID: <aw_nCRWgQnS4_RDX@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <2662280c1da8bef86018c4ea2663ddf5b14f1639.1796043912.git.geert+renesas@glider.be>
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
In-Reply-To: <2662280c1da8bef86018c4ea2663ddf5b14f1639.1796043912.git.geert+renesas@glider.be>

On Mon, Nov 30, 2026 at 02:12:35PM +0100, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> Prepare for mapping to other than fixed-rate clocks by adding an array
> of clk_hw pointers, indexed by the clock map entry index, and populating
> it up-front.
> 
> Move r8a78000_cpg_priv.fixed_hws into get_hws(), as it is no longer
> needed afterwards, and drop NUM_FIXED_CLKS.

This one I didn't really get, but I trust you and Marek. Just some
namespace issues I discovered now...

> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

This one still stands. It works fine for me.

> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

> -static const unsigned long fixed_clk_rates[NUM_FIXED_CLKS] = {
> +static const unsigned long fixed_clk_rates[] = {

r8a78000_fixed_clk_rates?

> +static int clk_id_map_find(const struct clk_id_map *map, u32 dt_id)

r8a78000_clk_id_map_find?

> +static struct clk_hw **register_fixed_clks(struct device *dev)

r8a78000_ prefix?

> +static struct clk_hw **get_hws(struct r8a78000_cpg_priv *priv)

r8a78000_ prefix?


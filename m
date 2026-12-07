Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684146;
	b=P8f2jR1epmhSDdx1ZeP/6shzxda109dP8Z8EfxhBApXmt4l1vpS7lEikCNsqagxG5nCm
	 0s62rJF1g1k8Bk/DPf6RLTVgbSvnU2M66xv4hY25yHYO0yAVQS97pnOH4XygJgCFoxueH
	 oI0lQBFlBUhX/p8hOIju3523vp8DejQCSehD42pU8jkSNucFKgmikEOI6OOVdVPeILax9
	 BwkOh0nVO5Cw0eNbRSG7uk+2xVN9ytBUPx6n8s38MEHLGpY7ElWLg3vmRbAUZnR3fvv7B
	 oTbX4ZToG+7IagRBwSk9n2wmHpx++m8/i+qTCujriL6GjtRrPVe+tJgxC5Zl0KL7Dmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684146;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=gnhBPq2OAS3tp+iYnms/vcitzfl2NJL1LcdAeAVsD5c=;
	b=0ZL758Uw63dAlLFKZw+D+aTz3lcIG1hxa+tqqwl+h1+dwshVtF5MS4FznqAtCH6GHTMq
	 pRRYn5d0P9COG9ce1Hg5tc4caGO9txqECe76TAlhGBrVtyEd0KZmZgrVfmqKCRT75lZxv
	 BjOPivG4F3zV4M0vVAEerJT/0vU/aheATQZcZl3ssvj/7e0y7cqSxACUklK4gKRJYYD/n
	 0TjIHtSTPt1oX6j3GWaqBUGxggq+90lXIs5ioIznSgCT899i7RlzxaZTL7WY3jZbe0R9N
	 gUCkVw3EcjUjpc95T4LZW04B0caCe6d5T3CNJMHi6FK4CPf0wrZ0qG2N1DTLAeR75Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+2Szh+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E183C606A31D;
	Mon,  7 Dec 2026 22:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+2Szh+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 194841F00936;
	Mon,  7 Dec 2026 22:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684145;
	bh=gnhBPq2OAS3tp+iYnms/vcitzfl2NJL1LcdAeAVsD5c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V+2Szh+GgZfQuUoYYUTj4q3idZv0gTBOepzN0z7CWPcx/J9Ihju5vwfNG/Uj9tKQp
	 QR/ZhRYGvqwiu+GLinV9+8Tf/34GtGgLD+fNDhkob9sEtYjIXco7d2R+DtowJEY0/p
	 bnM1/FMIhasGaykaAX7BT0dtepc+/MXYwvtZuEDftzAuQfMLswG6JuiP03wa0CXLUx
	 D6GyiARwEcg9I7ojm0U81YvYZ8OU1HYc1Ehqj7H+8XT1cBVzPgrtzWiwuWmIOu9DWd
	 7j6+2zXGtWoA2RE3cFLNwI0RLIJtp4JEgD27oKXTtpY9naBPH7p+CIoR77Ie3CzWd6
	 llA3HbljYK2Wg==
Date: Mon, 7 Dec 2026 17:55:42 -0500
From: Brian Masney <masneyb@kernel.org>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Peng Fan <peng.fan@nxp.com>, linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org, michael@amarulasolutions.com,
	arm-scmi@vger.kernel.org, imx@lists.linux.dev,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sebin Francis <sebin.francis@ti.com>,
	Stephen Boyd <sboyd@kernel.org>, linux-clk@vger.kernel.org
Subject: Re: [RESEND PATCH v15 0/2] clk: scmi: fix the i.MX OEM spread
 spectrum configuration
Message-ID: <axc5bkcPbAppxo7-@x1g10>
References: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
 <179666850327.22468.1867598868987668645.b4-review@b4>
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
In-Reply-To: <179666850327.22468.1867598868987668645.b4-review@b4>
User-Agent: Mutt/2.4.3 (2026-10-09)

Hi Sudeep,

On Mon, Dec 07, 2026 at 01:35:03PM -0500, Brian Masney wrote:
> > This is a resend of v15 with the collected tags, no code changes.
> > 
> > Patch 1/2 is a fix for 7.3: the i.MX SCMI OEM extension converts the
> > spread to the wrong unit, so the hardware is programmed with no spread
> > at all for any valid configuration. Patch 2/2 rejects the
> > configurations that do not fit in the OEM fields, instead of silently
> > truncating them.
> > 
> > Cristian replied "LGTM" to 2/2 [1], but without a well-formed
> > Reviewed-by tag, so I did not add it.
> > 
> > Sudeep, Brian is waiting for an ack from the SCMI side to pick these
> > up. Could you please take a look?
> > 
> > [1] https://lore.kernel.org/all/avMtgxmGXTbTKG1t@pluto/
> 
> Given the reviews on this series, I'm planning to pick this up sometime
> after Wednesday, and send out it for the v7.5 merge window unless I hear
> otherwise from you.

Actually I'm grabbing this series now. I'm making a clk-scmi topic
branch so it'll be easy to take out of clk-next if you have any
objections.

Brian

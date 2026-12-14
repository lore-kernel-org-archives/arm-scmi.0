Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262849;
	b=S6tjQjdq3mHXFxLZbT28zgJQsgHu2Dkjv7WfLsV4CWFmJcrqTlopk6tHErGo/npWPR4X
	 m6FuJvi/11iWalvQarPHttBiZdkJGm8KtG4FsS+AmPBLMohO5i2v0jRzTKmjECod9byZq
	 NT93WI4am5lbScfPfEcFDE6rL6o/jb7mUvlZt1KH4mttzC13kZgl0MKD1SDCD/X5KmkS5
	 1Mtx8lQsnwsFRWVIr9L2Q8sQXQxz3xx6uzoYfTjVQ2LFaAXLbSDbn3SunfAQ0+GMYiH+2
	 x04fZAGij9Pe97vtaeSQ1WBEzE8++4oLglP/vWXYNLchi03+APTu8N6DB5dv5JLy5MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262849;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 User-Agent;
	bh=uvViAd8Q4ESIh5+LcDVYBn5EBs22y1sKeslYNNAYj+w=;
	b=D+v5TmjFIEWLd/YGYdC4ZMVoV5Q+qVingRO/URVCCP8XEkDvZE+NLIqmkNjs9erWVyEO
	 jsYneFQu7wBfrA0yNznZfTwlPvqfgkNZ49/HUyQuNYwt++857M9rewGgEunPc6LqJP1Zr
	 Karpb4++zW32HYxDQRcM/PafxUfl+PYClxUO3KfuXteocGMiYX7wmpzgEQamKc2ujgdPE
	 MLv9SyxTbxHSbbzOU5RkkXnXH4FJFve0gR2XW9F2U/AblV6Tv6DgzbpNSwPWA8kKoIMdv
	 FTzKZFM3SdwlPaVnSr+u/J/a9fPCt0a8U4dSiAvNqUTN9WrIEyttpHqWzFNN+ZS249Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N369QnMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC44606A31D;
	Mon, 14 Dec 2026 15:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N369QnMd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4A71F00936;
	Mon, 14 Dec 2026 15:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262848;
	bh=uvViAd8Q4ESIh5+LcDVYBn5EBs22y1sKeslYNNAYj+w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N369QnMds141jkvhNYSw9pAA2DclYV3rmKzkThfzpclgbwqO3n82cDym0kDW9J9jR
	 7fDQzGLjCSLsIs759n1OkuSmDdsHAyytSEen4ZB7H0hXxpnfvVrBgbNvTfWsI4emjL
	 PBoh5zrazmB0h1zw0mfAP7E1G8LDRSG0nHBjYXwhqykc3w5tnNst0DDdDAv5PtQdhM
	 lm5P/XnpIrCnS9rq4fa3hYJ1Noh9fcwRpu14whbGNXBmMtLiChKptOWCmB9Jel1hLz
	 Il7spg+C4/bButIfe/l4gkwmlcexuj5XQpx3s3Dyhxq/a3ijmkD4tjZpIKHyrBin8P
	 uL8G+0Bdh17WQ==
Date: Mon, 14 Dec 2026 10:40:45 -0500
From: Brian Masney <masneyb@kernel.org>
To: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-doc@vger.kernel.org,
	Alberto Ruiz <aruizrui@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	Christophe Lizzi <clizzi@redhat.com>, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, arm-scmi@vger.kernel.org,
	Eric Chanudet <echanude@redhat.com>,
	Enric Balletbo <eballetb@redhat.com>,
	NXP S32 Linux Team <s32@nxp.com>, Jonathan Corbet <corbet@lwn.net>
Subject: Re: [PATCH RFC 0/2] firmware: arm_scmi: clock: stop discovering
 every clock at boot
Message-ID: <ayAN_djozRUDTSU_@x1g10>
References: <20261113-b4-scmi-clk-on-demand-v1-0-7fd162097b57@oss.nxp.com>
 <f04dd615-665c-4b29-bcda-f05a01fa5317@oss.nxp.com>
 <axKlnR6Mz6wt-Edn@pluto>
 <a213463a-b786-4168-8f75-5eaef0c480d3@oss.nxp.com>
 <axq565ZBTk5v5yhg@x1g10>
 <95f8c5e6-0f65-4a3d-992f-8a17f4e42f37@oss.nxp.com>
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
In-Reply-To: <95f8c5e6-0f65-4a3d-992f-8a17f4e42f37@oss.nxp.com>
User-Agent: Mutt/2.4.3 (2026-10-09)

Hi Ghennadi,

On Mon, Dec 14, 2026 at 09:18:53AM +0200, Ghennadi Procopciuc wrote:
> On 12/10/2026 4:40 PM, Brian Masney wrote:
> > On Mon, Dec 07, 2026 at 08:26:28AM +0200, Ghennadi Procopciuc wrote:
> >> Thank you for taking the time to review the series and for the feedback
> >> on its intent.
> >>
> >> I agree that the SCMI server is supposed to present each agent with a
> >> per-agent view: the specification requires that clocks an agent cannot
> >> access are not visible to it. Combined with the requirement that clock
> >> identifiers are sequential and start from 0, this means the clock IDs
> >> seen by an agent depend on how the platform is partitioned; any change
> >> in the partitioning renumbers the clocks.
> >>
> >> On heterogeneous SoCs, a hardware firewall is often used to split the
> >> SoC resources into multiple domains, e.g. Linux and real-time. Users are
> >> free to decide which peripherals each domain owns, depending on their
> >> needs. For example, in one configuration Linux may boot with only the
> >> console and storage, while in another it may own the entire platform, or
> >> anything in between.
> >>
> >> On the other hand, the clock IDs are referenced directly in the device
> >> tree, which is an ABI. If a strictly per-agent enumeration were used,
> >> the IDs would change with every partitioning, and a single upstream
> >> device tree could no longer describe the platform consumers would get
> >> the wrong clocks or fail to probe, which can leave the system unbootable
> >> when critical clocks, such as storage or console clocks, are affected.
> >> Building a dedicated firmware and device tree for every possible
> >> partitioning is not practical.
> >>
> >> Given these constraints, the practical choice for such SoCs is a stable,
> >> system-wide clock ID space, with access restricted according to the
> >> partitioning. This does not have to break the per-agent model: clocks
> >> owned by another domain can remain visible as restricted clocks, where
> >> the agent can query them but any attempt to change their state, rate or
> >> parent is denied, as reported by CLOCK_GET_PERMISSIONS.
> > 
> > Putting the ID issue aside: The different configurations of the SoC
> > resources will need to be described in device tree with a series of
> > dts / dtsi / dtso files. You won't have one single DTS file that works
> > with all configurations.
> > 
> > Bringing it back to the ID issue: The issue for SCMI right now is that
> > the clock IDs need to start at zero, and be contiguous. How about if in
> > the firmware you gave each agent a virtual clock ID that's stored in a
> > table and is stable for that configuration, and use that virtual ID to
> > map it to the real clock ID in firmware? Then in the relevant DTS files,
> > you can just include a header file for the clock IDs that are relevant
> > for that particular configuration?
> > 
> > For example, take a look at arch/arm64/boot/dts/qcom/pm7250b.dtsi: It
> > uses PM7250B_SID, however that's not actually defined in the file, and
> > is defined in the files that include pm7250b.dtsi.
> > 
> > - arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts sets it to 4
> > - arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts sets it to 8
> > - arch/arm64/boot/dts/qcom/qcm6490-idp.dts sets it to 8
> > 
> > So you could have different .h files with the various clock ID
> > configurations to keep a stable name in device tree, and allow the IDs
> > to be different.
> > 
> > Separately on your cover letter you mentioned the clk_disable_unused
> > step and I have a patch set to improve that.
> > 
> > [PATCH v4 0/9] driver: core: add a shared sync_state helper for clocks, interconnects, power domains
> > https://lore.kernel.org/linux-clk/20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com/
> 
> If I understand correctly, your proposal is to use symbolic names for
> the clock IDs in the common device tree, while defining their actual
> values in configuration-specific header files.
> For example:
> 
> s32n79.dtsi:
> 	uart0: serial@4a030000 {
> 		compatible = "arm,pl011", "arm,primecell";
> 		reg = <0x4a030000 0x1000>;
> 		clocks = <&clks UART_CLK>, <&clks UART_APB_PCLK>;
> 		clock-names = "uartclk", "apb_pclk";
> 		status = "disabled";
> 	};
> 	
> s32n79rdb-variant1-clocks.h:
> 	#define UART_CLK        0x9a
> 	#define UART_APB_PCLK   0x9b
> 	
> s32n79rdb-variant1.dts:
> 	#include "s32n79rdb-variant1-clocks.h"
> 	#include "s32n79.dtsi"
> 
> 	&uart0 {
> 		status = "okay";
> 	};
> 	
> The header would define the virtual clock IDs exposed to the Linux agent
> for that particular configuration, while firmware would map them to the
> actual hardware clocks.
> 
> Is my understanding correct?

Yes that is what I am proposing.

> If so, this means each partitioning configuration would need a matching
> device tree and clock ID mapping. It would also mean that the clock IDs
> defined in the upstream device tree could no longer be considered
> universally valid across different firmware configurations. Instead, the
> ABI between Linux and firmware would become configuration-specific,
> requiring the DTB and firmware to agree on the virtual clock IDs.
> 
> If this is considered an acceptable approach upstream, I'm fine with it.

I'm not a DTS maintainer, but I suspect it should be fine since this is
used elsewhere.

If you didn't have the clock ID issue, you'll still need to have a
series of dts / dtsi / dtso files that describes each of the available
variants. I suggest figure out how you'll do that first.

Then at the leaves of the DTS you can define your virtual clock ID
mapping.

Brian

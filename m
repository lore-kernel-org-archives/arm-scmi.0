Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973770;
	b=XHfW4r/EmJnGPYi/hK8fKbz/Xd2onNCttA26jcOpLy3BkDjpbciutJ+VSVWERcEWjla3
	 I1lZMXe2myorQMbJoZbYzgzKn0eZFJC8fl/5s9SqC4l/x9QAJkayNI7SCz/rsPQ7r88eT
	 i9V69Aj7VnvI3F7yCgiOh4CA2l34Xm36dH+osBocwfLIbJ8kmvNx/h6qcC2ir8zGx3RKm
	 zx3JVSie7Jt6Ddv4Oj2EiTi0Lzv7uBQU6ZoOfLuWSkk6wRJnLfo3QaJCZVbbmNc0zDzw/
	 N5Xvy88quqSt0bJ3iGUeaa7HnpRdYgkMp9wovpDv/WJ8v2xKghz5h4h+7MU6LSvA8iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973770;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bD3YxgIY2J+izlsvbXTL0LsFcNbxG1RLuG9fgqQHSlM=;
	b=HAzdns/1TTL99XSkDIT7n2Tr8SWDtYZamuA9NslYBXzoiYiahN2UN+yGFoKQXx8xvanN
	 ibLvrUwSI7F439ZjHnKR+Y6Zk8F8gzLv6bf2p98OX0Ur/Xxt7yq2ALx7vswLxeJmCAHuD
	 iNoyXcuYk2RasQagLO6AJHBM+Eqr56iPw++WEEs9WIVEa9hcxuqDuJOt5hyyLKVi2qTEY
	 UaEkRu+DwAQPlBZAKGRsivEBCw+Q4eFnPUsTZsgi6qnGjOg6aNK092AeuN4jyaqJVAtzQ
	 IbjbVUkALHNwwoT8a+Mf2xRqqjozbE5G6oSW0G5RnyFhXEwvPOwHqMw80TV6rCASKRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tg5sXtt8;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24D6F606A330;
	Fri, 11 Dec 2026 07:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D6F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tg5sXtt8
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 587C22F;
	Thu, 10 Dec 2026 23:22:45 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6167C3F7B4;
	Thu, 10 Dec 2026 23:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796973768; bh=fTbCDusHK20qIMemhZJqnpbxfj5AOjtRtMwZHZDpC04=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tg5sXtt87SC5ygPPQTdmKFdzVZlfrdpkdJrOz6i8d39xx0L5Tqhg8IqR1dNZUfJ/s
	 qlegyetOYDT87kZX0FrVjpFFqk0pOTYZKTyFa61ss1fGUHn05gVH+VsUT1Y58bF26c
	 Y+vHTQobzRFG4Qu2yZBAS8Y1jJTJ+EeEtHSy0KpY=
Date: Fri, 11 Dec 2026 07:22:37 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
	ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
	fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
	aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 3/4] firmware: arm_scmi: Add SCMI protocol support
 for MPAM-Fb
Message-ID: <axukvarSscd5h178@pluto>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
 <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>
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
In-Reply-To: <20261210113420.128-4-huang.yiwei@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 07:34:18PM +0800, Huang Yiwei wrote:
> From: James Morse <james.morse@arm.com>
> 
> The Arm MPAM Firmware-backed (Fb) Profile describes an SCMI based
> protocol to access "Memory System Components" (MSCs) in a "Memory System
> Resource Partitioning And Monitoring" (MPAM) enabled system.

Hi,

> 
> Add SCMI protocol support for MPAM-Fb MSCs. Implement the
> MPAM_MSC_READ and MPAM_MSC_WRITE commands used by the MPAM driver to
> access MSC registers through the SCMI channel. Only version 1.x of the
> protocol is supported, as the message layout is only defined for that
> version. The version advertised by the platform is checked, as the core
> falls back to the version supported by the driver when it can't
> negotiate a version with a platform advertising a newer one.
> 
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>
> Signed-off-by: James Morse <james.morse@arm.com>
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
> ---
> Huang Yiwei: reworked to provide typed msc_read() and msc_write()
> operations that build the MPAM-Fb payload in the protocol, instead of a
> generic message transfer operation.

Beside the doubt about the SoB chain that Jonathan already pointed out,
can you please annotate (in a shorter form) this change of yours above
in the commit message as usually done like:

Signed-off-by: James Morse <james.morse@arm.com>
[Huang: reworked to...]
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>

...so that this rework is tracked in the commit message

> 
>  drivers/firmware/arm_scmi/Makefile    |   2 +-
>  drivers/firmware/arm_scmi/driver.c    |   2 +
>  drivers/firmware/arm_scmi/mpam.c      | 157 ++++++++++++++++++++++++++
>  drivers/firmware/arm_scmi/protocols.h |   1 +
>  include/linux/scmi_protocol.h         |  16 +++
>  5 files changed, 177 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/firmware/arm_scmi/mpam.c
> 
> diff --git a/drivers/firmware/arm_scmi/Makefile b/drivers/firmware/arm_scmi/Makefile
> index 780cd62b2f78..caa61f16d12f 100644
> --- a/drivers/firmware/arm_scmi/Makefile
> +++ b/drivers/firmware/arm_scmi/Makefile
> @@ -8,7 +8,7 @@ scmi-driver-$(CONFIG_ARM_SCMI_RAW_MODE_SUPPORT) += raw_mode.o
>  scmi-transport-$(CONFIG_ARM_SCMI_HAVE_SHMEM) = shmem.o
>  scmi-transport-$(CONFIG_ARM_SCMI_HAVE_MSG) += msg.o
>  scmi-protocols-y := base.o clock.o perf.o power.o reset.o sensors.o system.o voltage.o powercap.o
> -scmi-protocols-y += pinctrl.o
> +scmi-protocols-y += pinctrl.o mpam.o
>  scmi-module-objs := $(scmi-driver-y) $(scmi-protocols-y) $(scmi-transport-y)
>  
>  obj-$(CONFIG_ARM_SCMI_PROTOCOL) += transports/
> diff --git a/drivers/firmware/arm_scmi/driver.c b/drivers/firmware/arm_scmi/driver.c
> index b753a02f1358..490f68926ae3 100644
> --- a/drivers/firmware/arm_scmi/driver.c
> +++ b/drivers/firmware/arm_scmi/driver.c
> @@ -3629,6 +3629,7 @@ static int __init scmi_driver_init(void)
>  	scmi_system_register();
>  	scmi_powercap_register();
>  	scmi_pinctrl_register();
> +	scmi_mpam_register();
>  
>  	return platform_driver_register(&scmi_driver);
>  }
> @@ -3647,6 +3648,7 @@ static void __exit scmi_driver_exit(void)
>  	scmi_system_unregister();
>  	scmi_powercap_unregister();
>  	scmi_pinctrl_unregister();
> +	scmi_mpam_unregister();
>  
>  	platform_driver_unregister(&scmi_driver);
>  
> diff --git a/drivers/firmware/arm_scmi/mpam.c b/drivers/firmware/arm_scmi/mpam.c
> new file mode 100644
> index 000000000000..16e357478ad5
> --- /dev/null
> +++ b/drivers/firmware/arm_scmi/mpam.c

This needs to be rebased on latest sudeep/for-next/arm_fw/updates
since the whole firmware directories layout has been reworked to
drivers/firmware/arm/scmi/

> @@ -0,0 +1,157 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * System Control and Management Interface (SCMI) MPAM Protocol
> + *
> + * Copyright (C) 2024 ARM Ltd.
> + */
> +
> +#include <linux/module.h>
> +#include <linux/scmi_protocol.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +
> +#include "protocols.h"
> +
> +#define SCMI_PROTOCOL_SUPPORTED_VERSION		0x10000
> +
> +enum scmi_mpam_protocol_cmd {
> +	MPAM_MSC_READ = 0x4,
> +	MPAM_MSC_WRITE = 0x5,
> +};
> +
> +struct scmi_msg_mpam_msc_read {
> +	__le32 msc_id;
> +	__le32 flags;
> +	__le32 reg;
> +};
> +
> +struct scmi_msg_mpam_msc_write {
> +	__le32 msc_id;
> +	__le32 flags;
> +	__le32 reg;
> +	__le32 value;
> +};
> +
> +static int scmi_mpam_msc_read(const struct scmi_protocol_handle *ph,
> +			      u32 msc_id, u32 reg, u32 *value)
> +{
> +	struct scmi_msg_mpam_msc_read *msg;
> +	struct scmi_xfer *t;
> +	int ret;
> +
> +	ret = ph->xops->xfer_get_init(ph, MPAM_MSC_READ, sizeof(*msg),
> +				      sizeof(__le32), &t);
> +	if (ret)
> +		return ret;
> +
> +	msg = t->tx.buf;
> +	*msg = (struct scmi_msg_mpam_msc_read) {
> +		.msc_id = cpu_to_le32(msc_id),
> +		.flags = 0,
> +		.reg = cpu_to_le32(reg),
> +	};
> +
> +	ret = ph->xops->do_xfer(ph, t);
> +	if (ret)
> +		goto put_xfer;

I know that Kernel style prefers bailing out on failure immediately like
this, BUT the whole SCMI stack around these command-exchanges is
currently instead laid out as:

	ret = ph->xops->do_xfer(ph, t);
	if (!ret) {
		///process successful reply
	}
	
	ph->xops->xfer_put(ph, t);

So I would keep this style for consistency.
	
> +
> +	if (t->rx.len < sizeof(__le32)) {
> +		ret = -EPROTO;
> +		goto put_xfer;
> +	}

This is NOT needed anymore since

	b7c4069735cb firmware: arm: scmi: Additional iterators consistency checks

which is queued in the above Sudeep branch

> +
> +	*value = get_unaligned_le32(t->rx.buf);
> +
> +put_xfer:
> +	ph->xops->xfer_put(ph, t);
> +
> +	return ret;
> +}
> +
> +static int scmi_mpam_msc_write(const struct scmi_protocol_handle *ph,
> +			       u32 msc_id, u32 reg, u32 value)
> +{
> +	struct scmi_msg_mpam_msc_write *msg;
> +	struct scmi_xfer *t;
> +	int ret;
> +
> +	ret = ph->xops->xfer_get_init(ph, MPAM_MSC_WRITE, sizeof(*msg), 0, &t);
> +	if (ret)
> +		return ret;
> +
> +	msg = t->tx.buf;
> +	*msg = (struct scmi_msg_mpam_msc_write) {
> +		.msc_id = cpu_to_le32(msc_id),
> +		.flags = 0,
> +		.reg = cpu_to_le32(reg),
> +		.value = cpu_to_le32(value),
> +	};
> +
> +	ret = ph->xops->do_xfer(ph, t);
> +
> +	ph->xops->xfer_put(ph, t);
> +
> +	return ret;
> +}
> +
> +static const struct scmi_mpam_proto_ops mpam_proto_ops = {
> +	.msc_read = scmi_mpam_msc_read,
> +	.msc_write = scmi_mpam_msc_write,
> +};
> +
> +static int scmi_mpam_protocol_init(const struct scmi_protocol_handle *ph)
> +{
> +	struct scmi_xfer *t;
> +	u32 version;
> +	int ret;
> +
> +	/*
> +	 * The core falls back to the version supported by this driver when it
> +	 * can't negotiate a version with a platform advertising a newer one,
> +	 * and ph->version then hides the advertised version. Backward
> +	 * compatibility is not assured, so check the version advertised by the
> +	 * platform instead.

This is an interesting corner case not supported by the current protocol
versioning support in the core, I would say that in order to solve this
in a generic way without querying again here, we could expose the pi->version
advertised by the platform in some new field like ph->platform_version (?)
and use that handle this

> +	 */
> +	ret = ph->xops->xfer_get_init(ph, PROTOCOL_VERSION, 0, sizeof(__le32), &t);
> +	if (ret)
> +		return ret;
> +
> +	ret = ph->xops->do_xfer(ph, t);
> +	if (ret)
> +		goto put_xfer;
> +

Ditto. (but you could skip all of this with ph->platform_version)

> +	if (t->rx.len < sizeof(__le32)) {
> +		ret = -EPROTO;
> +		goto put_xfer;
> +	}
> +

Ditto. (but you could skip all of this with ph->platform_version)

> +	version = get_unaligned_le32(t->rx.buf);
> +
> +put_xfer:
> +	ph->xops->xfer_put(ph, t);
> +	if (ret)
> +		return ret;
> +
> +	dev_dbg(ph->dev, "MPAM Version %d.%d\n",
> +		PROTOCOL_REV_MAJOR(version), PROTOCOL_REV_MINOR(version));
> +
> +	/* The message layout is only defined for version 1.x */
> +	if (PROTOCOL_REV_MAJOR(version) != 1) {
> +		dev_err(ph->dev, "Unsupported MPAM protocol version %d.%d\n",
> +			PROTOCOL_REV_MAJOR(version),
> +			PROTOCOL_REV_MINOR(version));
> +		return -EOPNOTSUPP;
> +	}

Also, I could be wrong because I have no clear recollection now of the spec,
BUT version 1 is the initial one I think, have we already dropped this support
in a following spec ? Is there a new version released of MPAM-fb at all ?

Thanks,
Cristian

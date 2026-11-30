Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050187;
	b=1XyRVWBGBXXkJ062OPkwbkKw0t6sUTn06OAB8Y3f+DGMHNnR/RJtiUtXm4xWpsgYZAAK
	 6amhBmysixLPm25yB6E+1+wcG2MObappO2s7rdm7zGBNCm8eXg1I8Kls+iRdJuTTwdo4i
	 t9GVWJNdNA/zlMbRWPYocyUPTyVpN+9nPY7ivzJYLYTmZBRNgjNzbDcdCPvr/P9gm9iE/
	 nV8TgBjDrh8hv3sx19b+hf+yCwedAW/Em9CPNJGqJ4KbV+qgi+97KZjWPQiuBckejlPaC
	 ARTe/d7b0WWWRcuk7473S0zAe0CQb72GjZNbVcfeFjq31h9Nz3iP5n3dmGCCak2+ddQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050187;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=S7pD4bzN/lzUou2+nmKvbZuXRGplkSlhv+nSusLM2Eo=;
	b=miM9o8+tYN8mGYEVdGkof7qoFB+45X8lQXazfJrnHAF/RrZD8gmOv3ffQhKH3X7mOBEt
	 SeywchQ+uK0cW01uA5bVlQZFv2LvhS8uDO4YjbWDJA+4GYlbuul24xCROBV8lc0tifQW/
	 /qok1nv2/MQt3QhA4v31aS++57bWkz37s2LBH8DjSIBBMxlasanmftKuoX7onLzhauYz4
	 iHW+MGUjSusPUA/MqTn5Q7IvpcM6Oed11x5/HdwGIHDiyuVkLpMTMUVqDsdmu/8+TuqBT
	 UM0Wr0i+SJr2GFrykMM8i7mRNusf7Omp6XWYHlvDoAczBhHmrR3BMxWXExwC9NRTSGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QNEqVntO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC616606A331;
	Mon, 30 Nov 2026 14:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC616606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QNEqVntO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0CB9D152B;
	Mon, 30 Nov 2026 06:49:43 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F17783F7D8;
	Mon, 30 Nov 2026 06:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796050185; bh=uGwuuY4jaU6ueULDiD8spWlzKm/+SYCfAWaTCDWsH+4=;
	h=From:To:Cc:Subject:Date:From;
	b=QNEqVntOX650VKHYxc9irEuRO/3wxu3rw8C/8eOfFyYBuv+Iqh54prfXoHhN0we/J
	 d6wBw09fFGeBSflCs9GZnR53cQ/Y2RPEdGuqrANsZGwnhutXGguPmCOObKvg28qzvQ
	 2jcE4OE2lL31b3PmjO7U8oohCyXm0TDtEdCphExQ=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	lui2012qwq@gmail.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [PATCH v3 0/3] SCMI Power Control fixes
Date: Mon, 30 Nov 2026 14:49:21 +0000
Message-ID: <20261130144924.343166-1-cristian.marussi@arm.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

A small series with a few fixes for Sashiko-reports.

Patch 1/2 is a fix to a possible deadlock already posted on the list.

Patch 2/2 is a rework aiming at fixing some unbind-time issues flagged
by Sashiko around ABBA deadlocks and missing unregistration of the reboot
notifiers.

Patch 3/3 is really a fix for an old bug that has always been there and
still not reported: no need to register a reboot notifier if we are not
going into shutdown/reboot.

Based on sudeep/for-next/arm_fw/updates that sports the new directory
layout drivers/firmware/arm/scmi/

Thanks,
Cristian

Cristian Marussi (3):
  firmware: arm_scmi: Avoid deadlocks between reboot notifier and
    forceful work
  firmware: arm_scmi: Rework SCMI Power Control driver removal
  firmware: arm_scmi: Ensure no reboot notifier is registered on suspend

 .../firmware/arm/scmi/scmi_power_control.c    | 108 +++++++++++++++---
 1 file changed, 94 insertions(+), 14 deletions(-)

-- 
2.54.0


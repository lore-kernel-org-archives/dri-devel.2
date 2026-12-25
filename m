Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D12606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=lGea8V/2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA00610EFB9;
	Fri, 25 Dec 2026 09:33:27 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 430DE10E18C
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 03:20:53 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id A1FF52800C2E;
 Thu, 24 Dec 2026 19:20:39 -0800 (PST)
Received: from irrational.integralblue.com
 (pool-173-76-3-207.bstnma.fios.verizon.net [173.76.3.207])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Thu, 24 Dec 2026 19:20:39 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id CA21467160D; Thu, 24 Dec 2026 22:20:03 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1798168803;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2t99VqP2Geo6TkO72WpVKAoi3bWTcvtxWAu1sDzSPfw=;
 b=lGea8V/2CYxdDCT5rKH3ywmK3RC21uSibEYQRS770Tdr8YMn8m4XzF0Y8NZJEMW8JmPmAl
 SL8c2zJAD7ey89LA7/HhtdcwxALQAwMLQcmNvqsxJ4++zIwUPlKGIkvBQfN/4Iccb3vmLj
 uCpHqgflDcF3aWEwsh9mlG+e1/LGXOPr2Nb+rB6AFiUMQbu/QoMbM5q0OXFitr7r2U+/y0
 H/g4xVxY6yyAjnxfr3W+QwDcsibLS2gqJSQCxhG0SkpI3KexXX2YESLF5c+i3DEZiavgLA
 MToWGneVav+FmpMORng5DM/MMVGn/SH6ANpJZjUTTUUvry8r7PFK0mPMhlAVNB+fqwt4eQ
 v6SdaM03rrCcX4DpWLuWwh4RbXuLQ2GovGPMNiUEDnDylt1voyCZtVXNtZ7CFKMkKraVcc
 E+T8R/0Y0/dBM1MWy7UhdESgoZCmO0tJ+cyOYaA/SoJswFsjIc+K9rl3DBkRYj3nDweMSL
 NIXaXmOS3w8r4gxsyr4s9+qA+2wVb8tptVvx+MFFSuWSOgPOblO9UjXVBWBgoDlczbDuRk
 09AwipmuD9kAKKxULvwe+rxOk9RXPkzHDE0RMrvclrasfSTiinlNdwxrPH9OY+wRTAJdV0
 qd7/pESeXv2WC2mX9+xe3N5Fg/5ziB31NLpmH2aoRP+eAovAXlsno=
From: Craig Andrews <candrews@integralblue.com>
To: Anush Veeranala <j@gnu.org>
Cc: Craig Andrews <candrews@integralblue.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Helge Deller <deller@gmx.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Scott Wells <gscottwells@protonmail.com>,
 John Mehawej <john.mehawej@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
Date: Thu, 24 Dec 2026 22:20:03 -0500
Message-ID: <20261225032003.117431-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798137943.git.j@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 1e1576.6b2de107.900ab.0
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 25 Dec 2026 00:50:41 +0530, Anush Veeranala wrote:
> Not tested: legacy DRM drivers, other fbdev drivers, and
> real hardware.

Thanks for the series. I tested it on real hardware and it fixes the
problem I reported.

Hardware: Radeon RX 580 (Polaris 10, DCE 11.2) with amdgpu, two monitors
(DisplayPort 1920x1080 and HDMI 1920x1200), text console only.

Kernel: 7.4.0 (Gentoo) with all three patches backported. The only
change needed was context in patch 1: 7.4 calls
fbcon_del_cursor_work_sync() in fbcon_release().

I read the connectors' DPMS state and the CRTCs' active from debugfs,
with drm.debug=0x17 and no other DRM clients open:

- Console blanked, then renderD128 opened and closed (the case I
  reported): the lastclose restore runs, both CRTCs stay inactive and
  the monitors stay off.
- Console blanked, then chvt to another VT and back: the monitors stay
  off. The log shows the check-only commits from patch 3, and no
  dc_commit_streams.
- Unblank through /sys/class/graphics/fb0/blank: both monitors turn on.
- Console unblanked, then renderD128 opened and closed: the restore
  runs and the monitors stay on.

The normal consoleblank=300 timeout also turns both monitors off. GPU
power then drops from about 28 W to 7.6 W.

For the series, as backported to 7.4.0:

Tested-by: Craig Andrews <candrews@integralblue.com>

Please disregard the patch I sent with my report; this series replaces
it. Mine read fb_info->blank, which stays FB_BLANK_POWERDOWN from
register_framebuffer() until the first blank or unblank, so from reading
the code, a restore before then could turn off an unblanked console.

Thanks,
Craig

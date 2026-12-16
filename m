Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B13AD606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=iSSmMG36
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2554910E218;
	Wed, 16 Dec 2026 14:33:00 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5377010E218
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=zaoQv16XB+Twgq/JAMEs6dHy9L4GWcZ7rC3L+YfI/6Q=; t=1797431573; x=1798641173; 
 b=iSSmMG36B4vKYEqakbXmLxqpEATsC0eFSvRw34YBtd307F9kExhewFSlXXTiMCPSVQcyGPllfFh
 4+hloiiOjAfmgpjSurGgUkKM6g1raZOv1uX6wj72y6TolkFYx0Xh23DPiXTW9etxrzxBp8yKHjT6L
 nlS707HXyy2kiHGYcHUWxOSnf+JmP6N8G/VwaXq1ijWHNRnkAmlj9/iZPmZmO4SQHydvqW74y8tQZ
 JQP1qaf7rZFu89ZR8eGOBlfIymsAnfDhTkBSM3k3guhKbSn7N3nvJr8ztAjae+1N8xtH4qwTuos03
 6CJuMQ2uagMnbNEdwy7ZOrl4rY3Jdo7UuyEA==;
Date: Wed, 16 Dec 2026 15:32:39 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Helge Deller <deller@gmx.de>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix
 Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
 Russell King <linux@armlinux.org.uk>, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261216153239.4107a2ef@kemnade.info>
In-Reply-To: <179681574315.43862.5332645907446183833@kernel.org>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info>
 <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info>
 <179681574315.43862.5332645907446183833@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 13:20:50 +0000
Lee Jones <lee@kernel.org> wrote:

> --- checkpatch.pl (1 issue) ---
> Line 497: WARNING: DT compatible string "awinic,aw99703" appears un-documented -- check ./Documentation/devicetree/bindings/
> ----------------------------------
> 
hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
end mess up with the parallel submission of two drivers for the same chip?

In general before doing anything else, do your review comments indicate that
you are fine with having two separate drivers for AW99703/6? Looking at the
diffstat for adding AW99703 support to the AW99706 deos not look like much
similarity.
No strong preference on my side. But I do not want to continue into a dead
road.

Regards,
Andreas

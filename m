Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF9D606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=B5v9X8J4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B127A10F774;
	Mon, 14 Dec 2026 15:47:14 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D862A10E88B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:47:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B45A21A1AA0;
 Mon, 14 Dec 2026 15:47:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7F9B960223;
 Mon, 14 Dec 2026 15:47:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 33FB3103C1BB3; Mon, 14 Dec 2026 16:46:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797263221; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=oUn0k0prXRzMP8jRyimzj6HuFaVv8fCat6If8eSW/PY=;
 b=B5v9X8J4kcCRlJbjaQ8nvhQeen03wDYwuXja3cAIukvsMbyFzuYW52huIwMIKFarqXYgfT
 5Wd2W22GJammaUp28kVzJLmddUHru8wq9VVQPeLwk8EAusxWhDn5Ns1dIuyBqvC0cOaxNJ
 z5jVSrdsB+P88NZDnsk/MUibGlC4HFaZrX+5wRqaHpewfMLsbdx+msyuhUYKL1aRqC5iul
 eiFdmNnsgrWXW4uG5WY25Lrfcdc8DXXM4TeLKhaY70poKYpQQ62HumT75ucKu2jCJKvm4Z
 9C5ze3H4wNHOlx45cwf1UiNiJ2oXIRNnMKxm75xblT3ZD9a4DAMRmSfvyS823Q==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: andrzej.hajda@intel.com, neil.armstrong@linaro.org, rfoss@kernel.org, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
 airlied@gmail.com, simona@ffwll.ch, 
 Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Cc: Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se, 
 jernej.skrabec@gmail.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
References: <20261111094845.1673-1-laixiangwu@cmss.chinamobile.com>
Subject: Re: [PATCH v3] drm/bridge: analogix_dp: Drop dead error check for
 analogix_dp_init_analog_func()
Message-Id: <179726321470.194244.17408775435349341568.b4-ty@b4>
Date: Mon, 14 Dec 2026 16:46:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 11 Nov 2026 17:48:44 +0800, Xiangwu Lai wrote:
> analogix_dp_init_analog_func() cannot fail: since commit 917c8d192ba6ad
> ("drm/bridge: analogix_dp: don't wait for PLL lock too early") removed
> the PLL lock polling loop, the function only performs register writes
> and always returns 0.  The error check on its return value in
> analogix_dp_set_bridge() is therefore dead code.
> 
> Drop the dead check and make the function void.
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: analogix_dp: Drop dead error check for analogix_dp_init_analog_func()
      commit: e5d08e0784996e02adb04efc03f5df2cfe461ae5

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



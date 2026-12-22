Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5577F606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=boc4IA82
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B94E010E9A0;
	Tue, 22 Dec 2026 08:26:11 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D11E910E9A0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:26:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DF6D14E41A84;
 Tue, 22 Dec 2026 08:26:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A5DA7602E5;
 Tue, 22 Dec 2026 08:26:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2D6C3103C1594; Tue, 22 Dec 2026 09:25:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797927961; h=from:subject:date:message-id:to:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=hj/xHtpdbkVJ3Pqzuh2tcdcOj7bi/LpgA3lNNQH73DY=;
 b=boc4IA82h2RfRNQ7nSbcI96PjiCdgTDTPwB++r7Ksj58wz9EAgdbVg95cVkOtbNQTPt0hF
 QtSjsrr5LRc/VCUjLIBT6tmqpCz/PZFkJfQQO4uP30o/kcFXEa5iS605iHnZ1RlTdGK8dq
 JszC2zq0TJlSeNhk5CXHym3/v3AzqZW2OXgFoq/Dtz2zRsmIYdcRSCNVBr5QDLj/dR9oJd
 +G6MeYNpCs5LGidweU9EgEuE37hnhBTczUdFJ4TewaEanyO0U544SGrmGLhHcpGC80n/cG
 rAeidnlTtAF50XlzyMlx/wN31RmFij/tuWLHabSqlVItuEF15jp6GYinlYWP+A==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: tomi.valkeinen@ideasonboard.com, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 louis.chauvet@bootlin.com, aesteve@redhat.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Andreas Kemnade <andreas@kemnade.info>
In-Reply-To: <20261117184019.430513-1-andreas@kemnade.info>
References: <20261117184019.430513-1-andreas@kemnade.info>
Subject: Re: [PATCH] drm/omap: dss: simplify omapdss_device_init_output
Message-Id: <179792795789.358863.4810384593202150164.b4-ty@b4>
Date: Tue, 22 Dec 2026 09:25:57 +0100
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


On Tue, 17 Nov 2026 19:40:19 +0100, Andreas Kemnade wrote:
> During reviewing of a regression fix is that function, questionable
> possibly unbalanced drm_bridge_put/get came to light. Sashiko
> review pointed out that of_drm_get_bridge_by_endpoint() does not return
> NULL, so the questionable code is simply unreachable and therefore does
> at least not harm. Remove the dead code.
> 
> 
> [...]

Applied, thanks!

[1/1] drm/omap: dss: simplify omapdss_device_init_output
      commit: 2e44714e70a674321d6ed71267657ff27102d035

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



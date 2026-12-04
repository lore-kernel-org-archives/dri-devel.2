Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E9A606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 19:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=rLE3gSIG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4B3910E89E;
	Fri,  4 Dec 2026 19:16:28 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B7A510E89E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 19:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=1+AFeDmH2KGyPkTSDQSWNx0EdjpB4g2yfdqONKWrAEk=; t=1796411782; x=2111771782; 
 b=rLE3gSIG/2eXhL2dB4GtowzQYDfuKvgBT8gB8Ghohb8lW9vLIklFQpPO7Qod8jZsDuA1mvcgRSh
 dzO+L5WMHjauX7wYaz1kkmenaxGEikdu/gUCgOHy95jEx3GHFy70o6Gdjkf1bXPpjX/Ll6MMbqVP+
 vJT0s7fxr24Kpo7h/68zlIkLKp7VdOu38hxSzclZGg3IMYkDQIuxH+ApyFvbzOnPgWNtlGF60viO5
 W1qa3vqOzmP6wtdq7itLwttLInkFh+Ms4ivFcrlc9x/u8dYsYaB+QTQU3itP7GX6eP6qV01QRn3C3
 MostbTazns6jdCJ1ksUdNG+txj/K7iwqOa5Q==;
Received: from [179.105.94.163] (helo=prince)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xZYlX-00000002DZi-09uj;
 Fri, 04 Dec 2026 20:16:19 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Iago Toral <itoral@igalia.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Cc: dri-devel@lists.freedesktop.org,
	kernel-dev@igalia.com
Subject: Re: [PATCH] drm/vc4: Use delayed_work for the BO cache timeout
Date: Fri,  4 Dec 2026 16:15:57 -0300
Message-ID: <179641175313.1407751.16931784049446630501.b4-ty@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130183424.185283-1-mcanal@igalia.com>
References: <20261130183424.185283-1-mcanal@igalia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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


On Mon, 30 Nov 2026 15:25:26 -0300, Maíra Canal wrote:
> The BO cache pairs a timer with a work item whose only job is to schedule
> the work on expiry. The common kernel structure `delayed_work` provides
> this directly, so use it and drop the timer callback.
> 
> No functional change.
> 
> 
> [...]

Applied, thanks!

[1/1] drm/vc4: Use delayed_work for the BO cache timeout
      commit: a7f49a2e1c3e6f1338f7ae6c8fbb1942a718b5ee

Best regards,
- Maíra

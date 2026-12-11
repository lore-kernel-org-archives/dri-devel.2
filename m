Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94224606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=i9T8dG0Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F13C7113402;
	Fri, 11 Dec 2026 14:15:44 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF098113402
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:15:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 0C1394E4196D;
 Fri, 11 Dec 2026 14:15:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D483260223;
 Fri, 11 Dec 2026 14:15:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0E5CD11ED00A6; Fri, 11 Dec 2026 15:15:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796998535; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=KN83PYl0Th0VnnitoD/OlT5K4iaC8YhkD9c2yYhC6xM=;
 b=i9T8dG0YbqcIpBj/e/UEIg8er+rqomF92xNGxs+iLBFiQdZ99slQi6/59uLPSyNYiTOpY7
 GkwDiIusTVDU+GayQUs2kDY/kRZFgGwXpKu3qgpk6fP7cYZNSSQ6V7e772NeG1Q6ZvEUXG
 DCR14bgSN4JjVbJGkk/uIiAYYi9wTV+Wlcv2Auw3zYzKMXtWhdIUEQKMNWsa6NEjnRXTL7
 g/UE/Lhwlvxy94I901+2iFHuxcw2NSdWJU0ctTcKaV4efxJHvw+CK9fo4KfSTlLKUf/X2g
 AWtXUT1ObzJMrVHCrrks1cNSaH9CulbmqTnFLCgysjHaMSemz0oRMLi7Gq3GVA==
From: Louis Chauvet <louis.chauvet@bootlin.com>
To: dri-devel@lists.freedesktop.org, Karthik Sarvan <karthiks1mail@gmail.com>
Cc: oaroraetimis@gmail.com, tzimmermann@suse.de, melissa.srw@gmail.com, 
 simona@ffwll.ch
In-Reply-To: <20261124054953.39432-1-karthiks1mail@gmail.com>
References: <20261124054953.39432-1-karthiks1mail@gmail.com>
Subject: Re: [PATCH] drm/vkms: Add DRM_FORMAT_XBGR8888 support to writeback
Message-Id: <179699853196.1336513.8921638025694021315.b4-ty@b4>
Date: Fri, 11 Dec 2026 15:15:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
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


On Tue, 24 Nov 2026 11:19:53 +0530, Karthik Sarvan wrote:
> VKMS planes already support reading DRM_FORMAT_XBGR8888, but writeback
> cannot write it yet. In the 8888 format family, writeback only supports
> ARGB8888, XRGB8888, and ABGR8888.
> 
> Add a pixel write function for XBGR8888 and include it in the supported
> writeback formats list so compositors and tests can capture frames in
> this format.
> 
> [...]

Applied, thanks!

[1/1] drm/vkms: Add DRM_FORMAT_XBGR8888 support to writeback
      commit: d80ef2682d699ad6425b08ebdf80cca70fadda87

Best regards,
-- 
Louis Chauvet <louis.chauvet@bootlin.com>


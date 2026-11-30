Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE87A606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 08:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=ZH+FGAXZ;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=mTiSU21e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0686D10F607;
	Tue,  1 Dec 2026 08:00:25 +0000 (UTC)
X-Greylist: delayed 343 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 22:51:14 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 605C310F51B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 22:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23;
 t=1796079073; bh=ZncpNSkEwrtoqDngN7M9hFanvzo9MoLGdJl99tddkBI=;
 b=ZH+FGAXZlXBLIu+fYcNhIrbQQ20HmyVbIXpr9B5QiMYCR+wMsKkD/q7YUeYYMT4HNXTcgoU9q
 921F74WJzBNCJ1QB13FvyLWUs2KXTSb9iVsLUV6zb9uR6VgigI+IYAKbsk7R1jAgkvSlKb9ikkf
 nE44EU4JRuH11bDv8qKRTFM=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796079073; bh=ZncpNSkEwrtoqDngN7M9hFanvzo9MoLGdJl99tddkBI=;
 b=mTiSU21er2BeKYgx/bWY8XXaHA+kafWq1X6zokHNLKacbPRDxN5Bcl6efY52exGfqPoMUTnFx
 W9l9YM+hSvNftJ3Skt22XXwcYrIFse73dqH0gj/7xKfkecPDgcJ1oHmDkscmMcODsGa5WOmXqEy
 lBILaiyhuy0YapX8+7dM/6Q=
CFBL-Feedback-ID: 6b0dfc87c9c93dac61dc6fa8:9ed79c7a200fc3566075b4f0be77e0cc
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0dfc87c9c93dac61dc6fa8
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 149.28.215.223
X-Forward-Email-Version: 2.19.40
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Lyude Paul <lyude.paul@maintainer.cc>
To: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Cc: nouveau@lists.freedesktop.org,
	"Lyude Paul" <lyude.paul@maintainer.cc>
Subject: [PATCH] drm/nouveau: Update my email in MAINTAINERS
Date: Mon, 30 Nov 2026 17:45:25 -0500
Message-ID: <20261130224525.188618-1-lyude.paul@maintainer.cc>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I'm not using my Red Hat email for patch submission or review anymore, so
let's update this now that my maintainer.cc address is finally working.

Signed-off-by: Lyude Paul <lyude.paul@maintainer.cc>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0afa391498d0e..9965093264303 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8574,7 +8574,7 @@ F:	Documentation/devicetree/bindings/display/panel/novatek,nt51021.yaml
 F:	drivers/gpu/drm/panel/panel-novatek-nt51021.c
 
 DRM DRIVER FOR NVIDIA GEFORCE/QUADRO GPUS
-M:	Lyude Paul <lyude@redhat.com>
+M:	Lyude Paul <lyude.paul@maintainer.cc>
 M:	Danilo Krummrich <dakr@kernel.org>
 L:	dri-devel@lists.freedesktop.org
 L:	nouveau@lists.freedesktop.org

base-commit: 89e6c97edc99949b51aad91072caf61b07bfde66
-- 
2.56.1


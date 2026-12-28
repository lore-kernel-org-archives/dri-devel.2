Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CFE606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eb9FU0Zq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90E7110E499;
	Mon, 28 Dec 2026 08:25:21 +0000 (UTC)
X-Greylist: delayed 436 seconds by postgrey-1.36 at gabe;
 Mon, 28 Dec 2026 06:36:37 UTC
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDB9C10ED0C
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
 Content-Type; bh=Ye81FHPfrpZ2kl+oXrkiaFg0r5/zDY5IKKJQPmx/hwE=;
 b=eb9FU0ZqYAfiaJDBjMy/Qt9LjRwHTGCoX7aefwOBlzdGENSEpva0SBS2WXafi0
 FOwSS5yxHBPOn4CroYAoi1QamjU8f0f/EcgkxwrTocw0gEA0yWAsIEOZA6cAEmnz
 7bMgIvPv2t7tI4Bu1rej9QaR2oBlQvGwJGxrIGTYeihL0=
Received: from localhost.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD3vx_NATJr3x9lRw--.56109S2; 
 Mon, 28 Dec 2026 14:29:33 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] drm/panel: Novatek NT36523 support for Lenovo Y700
Date: Mon, 28 Dec 2026 14:29:30 +0800
Message-ID: <02-drm-panel-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3vx_NATJr3x9lRw--.56109S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrCF1UKFWkuFWkXrWDAryUAwb_yoWxGwcE9r
 yrZFyDXw1UAr17XrnxAr15XFZIv34jkwn8Kry3Xry3ZryxWrsxCFs0y3sIvr1UZay7AF1U
 tF17Jw4SkwsIqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1_cTJUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A7a3msyAc4e2gAA30
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains drm/panel: Novatek NT36523 support for Lenovo Y700 for the Lenovo Legion Y700 Gen1
(TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
work rebased onto Linux 7.3.11; each patch is intended to be reviewed
independently by the subsystem maintainers.

The series was tested on a Lenovo TB-9707F running Linux 7.3.11-y700
with the corresponding board support.  Generic fixes were also
validated in the full Y700 tree.  Some patches are RFC because the
board-specific driver/DTS still needs mainline review.

Please review the individual patches for details and test evidence.
---


Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28844606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BIkMayFE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBE4E10E104;
	Mon, 28 Dec 2026 08:25:15 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F23A10E476;
 Mon, 28 Dec 2026 06:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
 Content-Type; bh=YwkL5pGLWbiOYz8uI122BSlzRn0tb2CvHM6PGgCrOYI=;
 b=BIkMayFET4YPLeX97hgo1ht8zfmjcQg+YfjS1yYsyaxSmJnqMbk4ni5phfbcuI
 lN9gyz13kzVbVbgeHIRL5XUbpJbwb68o0olq12oM4480SVenYBalzl7cE9nerHFC
 FMgukcbqH6c9z/WrVJ/avinGTXODQJP1JqThiUhGvs+Ho=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCMATJrY0hnOQ--.52210S2;
 Mon, 28 Dec 2026 14:28:29 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, gregkh@linuxfoundation.org,
 sakari.ailus@linux.intel.com, j@metarealtyinc.ca, i@seaslug.moe,
 arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 0/13] drm/msm: fixes and C-PHY dual-DSI support for SM8250
Date: Mon, 28 Dec 2026 14:28:12 +0800
Message-ID: <01-drm-msm-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgAniaCMATJrY0hnOQ--.52210S2
X-Coremail-Antispam: 1Uf129KBjvdXoW5KFy3Xw18JF1ktFW5AryfCrg_yoWxXrbE9r
 95ZFyvqw18J3W7XrnxAr15XFZFv34UKwn8Kry5Xry3ZryIgrsxCws0y3sIvr1UZFZrAF1U
 tFn3Jw4Ik3y2qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0SJmUUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w3KzmsyAY3feAAA3Q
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

This series contains drm/msm: fixes and C-PHY dual-DSI support for SM8250 for the Lenovo Legion Y700 Gen1
(TB-9707F, SM8250-AC).  It is a focused subset of the Y700 out-of-tree
work rebased onto Linux 7.3.11; each patch is intended to be reviewed
independently by the subsystem maintainers.

The series was tested on a Lenovo TB-9707F running Linux 7.3.11-y700
with the corresponding board support.  Generic fixes were also
validated in the full Y700 tree.  Some patches are RFC because the
board-specific driver/DTS still needs mainline review.

Please review the individual patches for details and test evidence.
---


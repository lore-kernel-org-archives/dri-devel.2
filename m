Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CAD606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gon6JHzi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43B3810E163;
	Mon,  7 Dec 2026 03:29:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DBF410E004;
 Mon,  7 Dec 2026 03:28:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D8A7161B39;
 Mon,  7 Dec 2026 03:28:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796614126;
 b=ckjkiARzIaA0NbWLiWr4sZM0G7XFm1wMkBG/a3G/JMLIdU/xS9GuunBCpMRf6zyE1izn
 nXkfPF2IEB62H690TXoFvbK2JUW47X4Hv9jg2sHqcKV6L7sZkUCzB3B2kdFozZlDIfSH+
 sakT08RW/F+mi5qYVyEChsPohFCsjFq+99zvAiUYvlNREosBfGwIkyzlW9JYYnSbWo2TF
 eM7K8OydMTChITCgChJ/0o4e8F/zOGWuxIFGy25Hz8djcmZ59KEwe6Y+WlgPKJqOkWuff
 lHaP6AhxgZdAG8d+qV4JHUlXNuIwMlEJA9TtcbSie+0NEH2tJn3Lt/xOXpS30G7dkQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796614126;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=rh/sLPCjMUIHX7hAeilnruEhFluS//gnY+b/C5oVZs4=;
 b=gxS7Zv1v6q0III222u/r97L/fzC6xGC2xeRDAh5NvKMKvP5KTqxIYruyN0dRDh7NQ6xK
 F0vn4n7cGMnC28C+ibaaB/n79WMv+HFitfuC03e763mJoAZMsEYXfIH33uYjxp4j6nYzu
 sSFICZgMc5ImxYiLvcK6Zzo7dQN+TQxbWYiKaikdm8wDUjiIpWmNpx8hBtbSWPejwoJYq
 8Y/AljKq/WydmhYVbBcCqM9UsFZkkzr+6cUuqULIOMkaE0C2XgIM8ytu2pM1LfTWXSWjd
 LHt1g2uPI636BFLlogo4dgVeMupecnfY40WUdnFmkGs/0VEEHO77Ak3mbnepF7uFCAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5DB741F00A15;
 Mon,  7 Dec 2026 03:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796614126;
 bh=rh/sLPCjMUIHX7hAeilnruEhFluS//gnY+b/C5oVZs4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=gon6JHziKKk60i5lsMEpWBUYx60pBA1QX7XkiOF7IoFa6ToYWTVlLAL/LowTf7JcK
 Q7QjoBnR4jpdZEnumMrXgdz/4UbP2LjmpvAMgXU9pE9SXPXtvEoZez6MImQPJiG9az
 oyjI6b23N0piLOAWwml4qLH3/+9lpag9lH0k0FpSL5bgHwnQ9xoVAp0+FppOU/0Wzr
 V83Ev0c85SKoqzHySQjkJO1/YCxVEddnF7SxtCOsbln0HrsAE24nRdwvNJE0tqvx/g
 KqljyZyciMLGXCNWdGIuql/pXgcMTy8aGCIlj3Z10/Fq25kvZpY1cIxVo97knRzPmW
 QzITB0ef64RKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E866650ACC;
 Mon,  7 Dec 2026 03:28:42 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 07 Dec 2026 13:28:38 +1000
Subject: [PATCH 8/8] nouveau/fsp: set mctp version 1.
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nouveau-cleanups-v1-8-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
In-Reply-To: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=876; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=KfuE1jYUh34aokftqIW3tF3NehGEN4ypoc/JxTJLWLs=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFifmbTpi0AUtq69u/QTt+9YFw+M8QMYPTOOJD
 8ufKgvrnBmJAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYn5gAKCRAMdPNZecSG
 vnIrD/wIiBW3gLZhXLxqkW9dqRDmOjPWyLKkcGqusYMeJFQQXe6O90RFH9bZ66qwsZM/4b2mC/3
 NpBdoGlHp+alpN3z7+hjX+XvFeC6xpze9t7lD19seecM0jJItAvc+6th5PQVZPbyybEt4bouKEL
 MgQHQNICsRb6YpYLD0YaS26roLsLcSTyXxLQqjBUR+9U73zbt23QHyqOPL78G9QuYtMZiKkoH4i
 YAE8yeqrD2ppQ/OSD33EgL0qS5ysatA3qxomEPxI/Y5ytW/YIflid1u/RiIllPApF0CtnxH3yiS
 OAZWa6COeoRw5z4cZ9NAub5+/qDKUp6Z7NvGxj6g5mF/qwvE9NlLILUZ8ZnP/xaA1dD2byS3GQf
 MWWEASFjdAtfdrpt3fiEn72rXGlGeILEo5lmbvCyUY0lRm6Reo497kUt/uAbCfkd37xKHQG88b/
 hPuNPHGivQ/tqeleBmKipTkF3PgBqxMP8327ePttFEihJj+y4YUM+UGRJzCetS9zj3I77gHpvzM
 Wjp5jhvKX2ePUnkLtbsk+XY3yrsC7qHOazfXcmbCRWU9RY1bEPIqZtWAx7PrPyg3KxuLmJgwWQa
 SM89t3GZ3bXALBOJEICTlNXdS+wMwKu897o98fb2eGfDWuRqLp94gxJp5732gSfmDR2+ZrpfYns
 nLKfCwqojwDcuNQ==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

this follows what open gpu does.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c
index 11c50f31375f..f336f63cf2d4 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c
@@ -158,7 +158,8 @@ gh100_fsp_boot_gsp_fmc(struct nvkm_fsp *fsp, u64 args_addr, u32 rsvd_size, bool
 		NVDM_PAYLOAD_COT cot;
 	} msg = {};
 
-	msg.mctp_header = NVVAL(MCTP, HEADER, SOM, 1) |
+	msg.mctp_header = NVVAL(MCTP, HEADER, VERSION, 1) |
+			  NVVAL(MCTP, HEADER, SOM, 1) |
 			  NVVAL(MCTP, HEADER, EOM, 1) |
 			  NVVAL(MCTP, HEADER, SEID, 0) |
 			  NVVAL(MCTP, HEADER, SEQ, 0);

-- 
2.56.1



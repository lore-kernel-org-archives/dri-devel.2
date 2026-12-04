Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E64606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUopqZM2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81F7111294D;
	Fri,  4 Dec 2026 06:35:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E23511295D
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:35:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 669FD625A5;
 Fri,  4 Dec 2026 06:35:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796366106;
 b=HzCfMqadjnKASVMX9nBL2+HCsFGOY7wGIoPswI++7cbOhqlQwxqHKYQgqZmdZRvAKgSP
 fqM5mg5XqKXFypf6/tyQmKapmOTJkm62j0puKxxJ6RRJarDt9KBOAgkLieodNoSkzVCye
 8qT3VwfCd2Jv6fxjiLTQV6E87vrjWa0MIUfyTNM1cn9U7JVZnneVukr/VuVEAmU8SHpTO
 /+BtQEXEMLbGKJ03UGv14szbIXsIRkgaK+tdFMzQbCWflnJmIUcQxSkErWigRFfRgvG3Q
 SUXdn6LMi12Ou1n4EJGUOoLxxRv/sarWzDW8dlNHeFQfvzoykfogOvm4juU4mwxGwlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796366106;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=yJKHmugBLq/fPNCx4zdSCCgaRhnEiWM4VJ8FKmeNjTo=;
 b=iOrw9RJ5hgyU9GY3QIDsYxX+5RrvsWGQuv6sjbD8k0bpYxHY6WbCH/ogK/UdEexntoiq
 5+vJ8njspW133iq9oaMCvJI16pH6g1OZTkevMvKZn3s8Zk4h90GPJN97nnncx6NqDnPQX
 hc8SEA6n5ughnIPEj1bAG3Y7aZTBvz3k8cyYgZwisZ0NcsukRCY5hZbsotKxgC/VDNKCl
 kTh0qZUH4t1gq9PpC21RR5CjaiewKbL7SK6N+frUyIke2WNzamVsPSOV7a9xsVV3VKc51
 E9rFPCw0DNN36ITasfDmKRQ+t0H3ARCOBH+FXKDUbYxdKWY3ksOQotOXvCx1ag3d3Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6C9B51F0092C;
 Fri,  4 Dec 2026 06:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796366106;
 bh=yJKHmugBLq/fPNCx4zdSCCgaRhnEiWM4VJ8FKmeNjTo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=LUopqZM2XvFdhcnzBKhFsUrsa0qC0DrN/MKdx6ySYHEi+ZyJnMYRk093MtYo0scEZ
 in5CYnSVQseqi9CbMYA5d0yI1kNfco+nZePiO2tk/N+0BPWcvY43J+WYjBs+slfMem
 KFXkNCUXkRz/MfrgavUjRAMLTSZAcVSMTSrx0ZhDallqXAJkRVo3gm0MMZ/aGmTIwv
 NZSTnQsbJj21TVxT96xbZsnjJqJtbwUsFenKytfDVPH2Gk5xZhaagky1GCjhPonB4m
 dH/FukF1cQl4gz7J/QURtt6WYQ6m/Ize1POdn5pIDMlFZHb9ge+BiYyKjZmu+KApP8
 SUFpIwPC+dNkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id EC0ED4D96F;
 Fri,  4 Dec 2026 06:35:04 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:35:06 +0000
Subject: [PATCH v2 3/4] accel/rocket: Stop the scheduler before releasing
 the IOMMU group
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-rocket-fixes-v2-3-e9f9bb6f1304@gmail.com>
References: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
In-Reply-To: <20261204-rocket-fixes-v2-0-e9f9bb6f1304@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Midgy BALON <midgy971@gmail.com>, 
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366104; l=1124;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=i7Xfg0zWal1dPfJL3gRqdysN3DcbX4kdYv4hnZpnvME=;
 b=hye5rmuL3tWN4/fE9r9Idat6EsGDH1/XI7C1iqW4kT5BXXIrJt1vsqTPpYFQSu5IgP6u3trKP
 gTlaQ0mjFhSBs2xQpxxxW8VHCLO5PBY5zEvMGMrDKxu+dFhmF+WKUl+
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arun Iyengar <aiyengar1990@gmail.com>

rocket_core_fini() disables runtime PM and drops the IOMMU group before
it stops the scheduler. A job that times out in between runs
rocket_reset(), which detaches a NULL group and drops a runtime PM
reference of a disabled device.

Stop the scheduler first.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/accel/rocket/rocket_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index d4c06ad4ba95..e51b64845a8b 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -100,11 +100,11 @@ int rocket_core_init(struct rocket_core *core)
 
 void rocket_core_fini(struct rocket_core *core)
 {
+	rocket_job_fini(core);
 	pm_runtime_dont_use_autosuspend(core->dev);
 	pm_runtime_disable(core->dev);
 	iommu_group_put(core->iommu_group);
 	core->iommu_group = NULL;
-	rocket_job_fini(core);
 }
 
 void rocket_core_reset(struct rocket_core *core)

-- 
2.55.0



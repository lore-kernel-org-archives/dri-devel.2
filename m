Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CDA606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8m/1YU0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04FC510EFC7;
	Tue, 22 Dec 2026 12:34:18 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83E2A10E00E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:33:50 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4eeeb4fbd5aso424333f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 04:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942829; x=1798547629; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=;
 b=p8m/1YU0vgep8Hc0suu5hnFkeNz8Wg0rZcCVhBOJypHX5CN3sQBmoVR9zLiXluonkf
 nmTiUDdqQkNFwm0Gh5e6AnoDtFRSbipx9EFZJojM0mcc8iycDrRt8NqAv0AsxFy4x7k5
 aEeH3cdeFvYE5aAIyKoOPTnmzhvMS+pVJGsUK+7Nv5CtcPs7QAYzEZXAF8P4DA7hEEj6
 T5ZJWAtOavYblf88nN7SHbFzANcMeX3HVW+/kOBjO9FKnmVbC2kab3oJZajsK4uSvxQC
 sfpKkcJwFVCkW4lc+Vnu/hHAswLivrg2F94sufcMjZYS7gb+W3/nxhCyytWDwBNoP/uX
 xSaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942829; x=1798547629;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=;
 b=BFxPQX/BfPib7/VCBK8mErmqUC/eiM1D0HJdTcMDzN3wpYTqgZcfGAxoIZ2+MA866N
 oJk3f90sw4Ut2Ap1XVsaAJXN9edlYA31FJXe5Wu/5nWytu6TyH3EN4vubyDdoggWBx7b
 t6mXLgIzAI0YfNhZjwlRd/zpsgzklL8Nhln42ACnPLmV/TAWkEZsK20JJoYU8xYgTS/X
 EclysMbk6shzD279jH4pSB6HxXc9ExW/8y6Ov9ivpwd4oRjNITqQDLLJE4h32lswOuSv
 CxB8PH64qhMieWEEvr94FBpRfpUEaxhZdeP5JWxsmW1G3EaQybm0qQVbblLc3+fR2P5s
 NSdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFm+RUqZTTVYkQqgLmMNmcSVi1bUu074qjCM4yjDoAPJk4yVanK/EdveRk9UEYetmCqC6bPMXzxCDE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHh0sp0ONcF8+b/acg030EHIhe1moE/OtX0pma82RAWQ3nz6xOz
 QjD3fJX5F0OxKv4aPAGBcR36Ebmfidqo0V+9AlmvGjJ3XaU2/j1FIbBn
X-Gm-Gg: AZFdTZcMVeGMbzKY3AeAUd2j3LFe+ocHmHXd5DZGubKrCp4TPhAlv76nGqLfJ3BeXkS
 mvOI8IyxPONMgLoLKb4zYr/W664HC82M1lPkGpsvrsqAS4Efo21ZtKc9TV7I6VJTtd5a3xVUPZq
 ZR4ED3hytM0fdRBe/x2X8IWIKu4JmkGywdJFiJAO/9rSlmvKfQ0Lum9rRoD2JpMtdeUir5UJaRc
 wOyEmBNtSwxBt1M3fzsbvzquOXPfWEqdLJpDGlI8L2DWp68TwkOEixNgzzRvVsP9lLIvjx04jKQ
 5cB8w/QkBYiXyCwH5iYu4tC4O5ScMfRajzgzU+u0h0G0iSjVnc0vGRyrV95CVOzdUZAjfw5T0Mo
 QtKEBFWK9kklMBNHHVv8HAyYuoRWILgQy4ZjadRodzl3EWBeNdo23NqOOGGQTeMXbmDC2h/JWmC
 VvaTEnyHKZvvOsF7v1oeONFhF8h2UnLw+RT6McLWxHcu8E6dQX74NKiXuEnKZcXbTZh5FsgFvPN
 yNwUCQpgGDSo46PCHqszhPj1gr05kOw4CxkpigMwAKA74f86pcb+FQbG6fuF3OaO9bWxnuI58TO
 HWr3yW/4kpARV+Vi7TLCO1X4XA+TErO0BG0buaTkBSYFMdcqhxv5ZpHWaBCRBQX8y5rRjM6x6g8
 gCNqm+1LOsIwxE06y7z5A
X-Received: by 2002:a05:6000:2489:b0:4ef:f291:26b4 with SMTP id
 ffacd0b85a97d-4effe8b8e48mr3605151f8f.38.1797942828867; 
 Tue, 22 Dec 2026 04:33:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:33:48 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 06/09] accel: rocket: Count the RK3568 command stream in
 single entries
Date: Tue, 22 Dec 2026 13:33:38 +0100
Message-Id: <20261222123341.89205-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged, and use it for the regcmd_count
sanity check as well: the PC_DATA_AMOUNT field holds
(regcmd_count + scale - 1) / scale - 1, so on RK3568 (scale 1) the
count is limited to 16 bits rather than 17.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 1c569ed86..02aafe3c4 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -293,6 +293,7 @@ static const struct rocket_soc_data rk3568_soc_data = {
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
-- 
2.39.5


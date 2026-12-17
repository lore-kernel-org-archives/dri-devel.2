Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E216B606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWo0pBEO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4127B10EF66;
	Thu, 17 Dec 2026 00:18:31 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CA6E10EE8E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:17:51 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so96970f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466669; x=1798071469; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
 b=pWo0pBEOLRmPc+EFtogRTXfr+m1UMAzRIXa5aVBplQh0AODGiJ91nTsrF42owYpij9
 ZvuR92Mr2SHno63sgb3DFsdagWnc0tqsS4mlQgzuneSKWrcVwYSWGRB/dhZ4gt5/8AlT
 uCQA+NZvnfdd8PARO0gtLxexfUDhKs08Vvk2KudqTra2XrBrDcmJ/xRmQpzgopiBWzd4
 KmUbVE2iVY3g/z6KKu1KtHTB0f/wlfTmoNKL6yfDXbGnat2sqevIGpc4msWRiuEg+hVS
 ufDpA8hjzYMHzfUjM2TyCCER5X3vrU5YFsj4WFxQOScSHoDymASHH50pTM/3YoVjNz07
 Z23w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466669; x=1798071469;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
 b=PIGcnl9XSvk8poLkEdBZqmMuA1ND7X7hP/XHe/cqaBhJTMWMSFAG4nsM82Gs/5vg/O
 UA+6c0tx4EaVvpb/Eu41i/IqUDroy9Wp6oxFE2ieQlN2xUxd6wWcbGT+Ly+ukRcgmQR6
 RtlhfafttXrT++cKYMobEEyy8S50rdQWdzuWUpOCornNecLBIh/Nk2JiAXWBJqImPBky
 wT0tx6ASx7FmV6QRyjM+IOWwo1f7Z32HZBNPXXON8LLz/skLnD/P8RfnxOyM9VYUVZha
 S5ZLPlGQ4eazXv0ByA3XCSQbMB9KixvELSQ2Q3opYf4vzzgVM9HW+xeFkLcUZoP2rweI
 YiFw==
X-Forwarded-Encrypted: i=1;
 AL+hErHgl3kJhzGZZXDnftbON0DXtAkzz/umwpB3u9Lpb9qOXzI94hjOP+J1JkPw2i3KiQIWFulQjda/m1U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGSuHPLf2wusgtog/YCaBkR6I9R+jhbzw0OPri8J2ySlHr3z4zQ
 t37I4/J5QsmlR23mqF7n9L8337QTrFYJhEP7SVAx5HW4ARQG2o3X+y7r
X-Gm-Gg: AZFdTZfUoOBOPoD9e46LZBa2+QEVOkmViy824RiG/HGP2732t782+KmOemrZIsxREfk
 TePhn+rubRtJB3d8Ehp4zlH835NBGlWVZ2kA0mXTITdsHXDESyEi68tHpFttBopNeGdKqvoJoL4
 Ir6ywQ7x0GC2QAtZ2usI4ZbUZoWzy9OPk8U83VTpkDPlfzxlgPUnOVPTpZ61iuIRGyOciVRrohU
 wW8zlX7pmlFwpM+2d5n7EQ4rdb583IP/IFHIkG82ZDUtSzVRh63roRqm0nxKyebDqfj+RJiT07/
 8jVHKiTPZn2+DeKcq+NB1cbw1CayhioVMO7zfnymiKT/it/UZvQxm5zw4RFdj2isOFGUHmeBGxn
 HWTM//+5w1LKib3KY1OHAgl4w+vlO89Mj7/768uQR+joKBXrh+6ORfcJQE0eYuv3Zn4nOaBJVdD
 blDEHDHsmJNCeKHmyK06nh8d48iDgma/utLDfQRBKmMDcuSJkxwyVOIy9nNh4Kx4n/VivU2NOI2
 0oFShSJySHcroMsx77uRPTeNJII0t3HbSuqyuWqiVp3mgLYcsGM19oTVwJVTMfbD/lrkuGNWXuO
 ilhxrdjCuWts2iNIGIFK3xA+JQvDT0ac9X5slAGhfEkHLZplkjX6Nyy8CsrCcAxzLcNQq4pTHb5
 kzn4jR5G2jNYWFKzyChKqgnr9kkHcWEU1NEgl10vTWksZnFU=
X-Received: by 2002:a05:6000:25c3:b0:4e0:f861:2ac0 with SMTP id
 ffacd0b85a97d-4ec1e7ff8acmr221501f8f.41.1797466669339; 
 Wed, 16 Dec 2026 16:17:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 16:17:48 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 12/13] accel: rocket: Return the error when a job of a
 submit fails
Date: Thu, 17 Dec 2026 01:17:34 +0100
Message-Id: <20261217001735.3242899-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, so the returned error must not
be -ERESTARTSYS: the syscall layer restarts the ioctl with unchanged
parameters in that case, which would replay the already-queued jobs on
the NPU and can corrupt in-place buffers.  rocket_job_push() ->
drm_gem_lock_reservations() can return -ERESTARTSYS on a pending
signal, so map it to -EAGAIN before returning.  -EINTR is left as-is:
it reaches userspace, which retries per the usual DRM UAPI contract.
(Fully avoiding the replay would need two-phase submit -- prepare and
lock the whole batch before pushing any job, as panthor does; noted
here as follow-up.)

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 570e536f8..5128efe9a 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -733,8 +733,22 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
+
+	/*
+	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
+	 * -ERESTARTSYS on a pending signal; the syscall layer then restarts
+	 * the ioctl with unchanged parameters, which would replay the jobs
+	 * already queued in this batch.  Report -EAGAIN instead so the error
+	 * reaches userspace.  -EINTR is left as-is: it is the standard
+	 * "retry me" contract and is not auto-restarted by the kernel.
+	 */
+	if (ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B7A606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfhScoUl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF20B10EFAF;
	Tue, 22 Dec 2026 12:34:17 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55A4B10E510
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:33:52 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4efcbe2087dso418515f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 04:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797942831; x=1798547631; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
 b=XfhScoUlNEaBSc5ACFv8DJjgtpizzJPLePBmBaDS5GTl+TcRRcIQJbBr+TlMeBJtC7
 LRlJApqloyEeWTBzSpYtiBTUxTgi5j7HD5h9IGTM52td+eyVS1R8BQ0b7R8oaR7XXBti
 jCPieRV+hpyQ4YbR4JjEliD/Zate759T4nWyhhId6z6rWlAyHDAkeM+w0xkS0MinJ3dA
 5Hlyk8K2tAlb8/pLXA1KRtXz/oeWM3VQFVDHjVENzfOc/t2xSCXrm9C09fo5nWZXaPzt
 I3mkQL4PcUPPRYnN8fBwuOQsEFmvTvFKLWUDUnHORaQzaS1p+6b5JzHSg0AVZlI+lu3J
 yiDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797942831; x=1798547631;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
 b=wtTiApBJzRc3PL0BHo9rGkbOKWTD9byWRiH7O53s+my1LBqQ6dKa8+h2dKxYFO8c/l
 fiauH6T+Oz7ZM1MDaQIospJgIcwuIFER28otSGSGYA0mwRmEacYgtWAsNwtHyxTrJgZd
 FSrIoUS8dl9o+DtMCAuvsQkpJ3Um0WRkRHkLihBOqGXL11KLm/NM9FVaHIbB8pAZNhgF
 wbjHgGepz7F1VNv+B/0mKbcArYP9AJLsTw6hdN2DQSFdXvLe+EutjPs84Cdf3FsTV7c5
 BRZfSSkFn3AK0wjfsu8o/021sDzSssA7r1f7hQtruflSuVx+Jms1BZ6b3Ojt+QhOVXIV
 32mw==
X-Forwarded-Encrypted: i=1;
 AL+hErEuPPHesR3PRw7ZkCDMu6Agc/pKfIR9ytD9sP9WQBp9FLtpWJaO5ABH1GlEKUgZzqitp54FJxFueyQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFCmeS6hKLG/lkvR6Q1ryc8m6N9ryiz33xDEbis9yEvI4wGDA/p
 8I692Gun3F+QPQ1Rshyy2/APQSsiNIYvq3vSWvh+2KbwSXV92TR4l+3N
X-Gm-Gg: AZFdTZeS+ukMnRv0G4HtcRwq9ZJrkhZiaqJk9CIHj44+0MoGHgDAenP5enSvKabq4sv
 4l2IHG/O+O2ceURqY6924aZUylzcejS5qx2lzy8e7Dc/yGZXOHlTCeVLnqNSqV/MtURPmTnDwp3
 zanm9m++EOT/b5RZPMOgbFKyKSEj22fOwzx0eRknCG+dkYd51JrY4bmch8S/TNyvyk4Rb7YKf0K
 WJPz96KOvN+g7VEUDIr9pC6fhzAJKQ/+jkX5eJELLhd4cLgBaz4Sa8uf7cYPta+S6kObYDzBd0Y
 k0L3d2JccQ0B5e8N0FF58F2VB5h/dmNtu53jzgup+DowLsFrdv7MsGxP+CDmN6+41TY5g/ksfHl
 jDPt0IaIOwf58vo20hJq9pQwst79VTEWtdy5epcWoGVSQlUORS9So2JY+DI8BQIVbLVdjHSgSMe
 sfwxZAfA5RjxHqDpcPc8P05VxTkaxXHyHh8VFF+qUjXRU63NzfjGd4Lb9fDMQvB/E4VjiVEY07p
 t8aSEckAVSIUduu8QudE1dOPR4+Mt02QGweXqGUE1DEHUZQz1ablH8X6APRMbbBRwAlutfovgxa
 oAQojpHra4gCyfOEFxeqOLVEz+mclZmCVMFO+61GZ6QdcNYAUpvpQCFrRnWNMj2fC3gD4F+yR7d
 uKI+CpLrdBA79hgY29CRz
X-Received: by 2002:a05:6000:2990:20b0:4eb:e7ec:4119 with SMTP id
 ffacd0b85a97d-4effbcc0e71mr2506529f8f.22.1797942830665; 
 Tue, 22 Dec 2026 04:33:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:33:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 08/09] accel: rocket: Return the error when a job of a
 submit fails
Date: Tue, 22 Dec 2026 13:33:40 +0100
Message-Id: <20261222123341.89205-9-midgy971@gmail.com>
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before. If the error is
-EINTR (a pending signal in drm_gem_lock_reservations()), drmIoctl()
in libdrm retries the ioctl with the same arguments and the queued
jobs run again. Avoiding that needs a two-phase submit (prepare and
lock the whole batch before pushing any job, as panthor does), left
as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8fa7f844c..2729ea09c 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -746,8 +746,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


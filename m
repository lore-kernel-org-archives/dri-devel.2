Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD84606A6BE
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKqDMrKt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0358A1124BB;
	Wed, 16 Dec 2026 08:12:03 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB65510FDB6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:56 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so1007663f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408715; x=1798013515; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W3cvSpKT4oZrko7jgMqOU4M2cX5z9FLTG2lAYIjFdUM=;
 b=aKqDMrKtHfJTLIQldKAb2Udmjq1ATOCraSEPep5Hre1htL22YiBqLTd/wU1TmPHZbP
 G94YzXglkRPe2vjkWxQC4VIEZeJGytGXPRYgXF7CQVzA4x2epywlGfZ2l3Sv74g2dH3K
 WySp08OQd7hlsIeJp+/WfhCOm+efifMLpbRWW0K0gelR7ssBLDoMt4Or7qVxNXo/FCuv
 QYBVlmZyRKS6pJfrxLeUl/a0/o8PNnTjti++BCud2qgmU+MB3Q4gDlrH/oJS5lzBv/zu
 oPkZ5ud/qcczwgQ26qpcD8FOhYxyYKRZpEyD93ZEr3q7pv9txqYpYauO07ZiiA++Kau/
 xdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408715; x=1798013515;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=W3cvSpKT4oZrko7jgMqOU4M2cX5z9FLTG2lAYIjFdUM=;
 b=BJmzxaXA+hsqmOP97xJttTp5nleomHg+DEflZkocaac8zHg4Q2R5994bzfu/UFO583
 8dh0F1Vm5lSuAsiuC7Rl7FmiTQWld/tlcbRTnMbdxnwAvhRFOOK5+unwpusp3fyumrtQ
 bIDBb4w5bdz7p8C9hHhk3rdQx6D6SRKZa1JIwqOBckK4kKTVTZ4Uozb4E0R++3AuLdFf
 iKOZ9yLgSw8ybmV2rGkRjddNMe8Ia27X+NWBe0Tro+43BIsuFfDWFgRi5qS9JS4PgZjd
 xQGCY/ckuPu1d+ImF4zY8XvY65/yOyRYswbCBsre7335gFLkOy+0tiAHY9ph6g1oR9DK
 /UPA==
X-Forwarded-Encrypted: i=1;
 AL+hErHNAZnib4FUlMQsKSo27tNi+sGQP+AF56h+QYdzO0KnMAYVkseTbm4H92ZXymgK1DaI47IZexsY7/w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE/pglKiuYAJo+uxaEkecgudLyvFBxt4jdAJJUFUeuXWuupcmIk
 Yg9wPpJd4DLzoFEHe3qxjuvXw2ND2qqhGzb7GNYHksALC0kYkJAwE/hw
X-Gm-Gg: AZFdTZdHzR8SxlhwVF59TdQyG0zrhyT05pWiuo4kyPCA+FL1K88X6s/6rWBZnfRnn4f
 ysnJNEz2ZHRTEpx8FusicJvJuaDk3yhg+JcyHYVl7sDq91w6XaOPppD7TQ3OoUHusdpEWGg6snu
 JOBjSRTwClmoNfjNFhM79EgHBDrH3elGhhxwWu8ZYflMAt/drBHY9efsmxLtxuAYz5te2Le07e/
 SAHiXdl4/5s5RggJHcHY0snz/C6UWt1cz/gjo4qErQI3+/JvWEHFeYvAuhMzy/xW+ADE2iQHJYF
 tkeOxiJGenreJ/vbjWhcgFGeWSgD5T2ur+3b3Vz1VyqLBpQP/riuuqCojVGPnVQfY/rGnJbS1HH
 ikaK/bCXE5HK0N+e1if5RImqKeiOt6GWHK5ZaZgIHEwNXxlmJGIu3SfhYhnX+a7NErs/8+Ym8EN
 2EHsyoGXhuz+S/7HbWLahHwkAJFY3a1+z7kqq1HR5chzv5FA055HLbUutBCmakKrIdSXnhctyZU
 gkUqDa8wQ6Th1IzTxK2VOQw0jztGCI049zYLym3H5eRjtJL+ZRsbSQQxk5L29q27ygZa5Pg+sIs
 rs6AGkwZua/2QlbG2wUiryNNPxiw7wThlGLHZvcf+bm42bKQmU16YjaDUKIIMQs+lCpRhCS760Y
 A5una0CRDOi8aLrB8OH9G
X-Received: by 2002:a05:6000:4a04:b0:4df:5f43:cdec with SMTP id
 ffacd0b85a97d-4ea800fdc18mr2539945f8f.55.1797408715191; 
 Wed, 16 Dec 2026 00:11:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:54 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/13] accel: rocket: Return the error when a job of a submit
 fails
Date: Wed, 16 Dec 2026 09:11:42 +0100
Message-Id: <20261216081143.2332759-14-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Jiaxing Hu <gahing@gahingwoo.com>

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error. Jobs before it
have been queued already, as before; the ioctl returns the real error
(not -ERESTARTSYS), so it is not restarted and replayed.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 464c5768f..8e2fd9452 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -728,8 +728,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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


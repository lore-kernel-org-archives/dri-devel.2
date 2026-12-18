Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D3B606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FeEGR492
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02D81113575;
	Fri, 18 Dec 2026 10:24:09 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AE0F113575
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797589441;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=SCtkjPA5JFf1KE+7CXjFaTQAdTnkMIbigg0u9fV9y5k=;
 b=FeEGR492tSl7ub6pFyehO3L5h0lKAMazuUJY4RMI5aCi9eDSnh570oFYPMzB3MlVpIG8+/
 hUYoQJdCbGO1DdnMrYJ4tyufQVMuNpGzz/PFhmj5xY4EKgSfX/yFddHfMoulLcCn8IFg8n
 SQ9MXcUQuaI6woiMe4RoYwD0f1uQQbc=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-610-0FnG6zVLMQSrK_A5tBXpIg-1; Fri,
 18 Dec 2026 10:23:59 +0000
X-MC-Unique: 0FnG6zVLMQSrK_A5tBXpIg-1
X-Mimecast-MFC-AGG-ID: 0FnG6zVLMQSrK_A5tBXpIg_1797589437
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 12B6E19560A2; Fri, 18 Dec 2026 10:23:57 +0000 (UTC)
Received: from ipedrosa-thinkpadx1carbongen12.rmtes.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6B9041956086; Fri, 18 Dec 2026 10:23:54 +0000 (UTC)
From: Iker Pedrosa <ipedrosa@redhat.com>
Date: Fri, 18 Dec 2026 11:23:50 +0100
Subject: [PATCH] drm/imagination: Add IMG BXE-2-32 as EXPERIMENTAL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-b4-powervr-rogue-experimental-v1-1-9139831c19e9@redhat.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrCMBAF0KsMs+5AE1uRXEVcJPZbBzQJk1oLp
 XcXfAd4OzeYonGgnQ2rNi2ZA7mO+P6MeYboxIHY9/7svLtIGqSWL2w1sTJ/INgqTN/IS3zJNLo
 +nSJiGgfuiKvhodv/v96O4wfnh07KbwAAAA==
X-Change-ID: 20261218-b4-powervr-rogue-experimental-d510b3aeab54
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Iker Pedrosa <ipedrosa@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: vFXemKqAxgP7dSsPbTq-AcyxuJ9Oywoqt-2s1uUkXqg_1797589437
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the IMG BXE-2-32 (BVNC 36.29.52.182) found in
SpacemiT K1 SoCs as PVR_GPU_EXPERIMENTAL.

This allows the GPU to be recognized and used when users set the
exp_hw_support module parameter.

Signed-off-by: Iker Pedrosa <ipedrosa@redhat.com>
---
Add support for the IMG BXE-2-32 GPU (BVNC 36.29.52.182) found in
SpacemiT K1 SoCs as PVR_GPU_EXPERIMENTAL.

This patch adds the IMG BXE-2-32 GPU to the list of recognized GPUs in
the PowerVR driver. As EXPERIMENTAL, it requires users to set the
exp_hw_support module parameter to enable it.

Imagination will promote this to SUPPORTED once the GPU is fully
validated.
---
 drivers/gpu/drm/imagination/pvr_device.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/imagination/pvr_device.c
index 992509d95d28..9186f3df10c6 100644
--- a/drivers/gpu/drm/imagination/pvr_device.c
+++ b/drivers/gpu/drm/imagination/pvr_device.c
@@ -536,6 +536,9 @@ pvr_gpu_support_level(const struct pvr_gpu_id *gpu_id)
 	case PVR_PACKED_BVNC(36, 53, 104, 796):
 		return PVR_GPU_SUPPORTED;
 
+	case PVR_PACKED_BVNC(36, 29, 52, 182):
+		return PVR_GPU_EXPERIMENTAL;
+
 	default:
 		return PVR_GPU_UNKNOWN;
 	}

---
base-commit: 9d3951739d71e676a1be144df83b6e3fcb6ef78a
change-id: 20261218-b4-powervr-rogue-experimental-d510b3aeab54

Best regards,
-- 
Iker Pedrosa <ipedrosa@redhat.com>


Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1C1606A32D
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IzzE18Cp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D649112A91;
	Thu,  3 Dec 2026 17:28:17 +0000 (UTC)
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E69AC112AD5
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 17:28:10 +0000 (UTC)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3869865a304so20060475eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 09:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796318890; x=1796923690;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
 b=IzzE18CplVyEs9xTqDCM6Ac2OTNC2BIp3vWGApojZXVj4TtGp7J8GftPYTSvYyi8Lm
 UggMP3y9FwS9kN+jD8D9te13i9MorhstanX87y3cJyLpOjZ/n19av1cEiznRCwb6kO7K
 llIoQBLLWDlrKcU6e48mBKtuNEfUE615rauYMDxY5fqtyhlzB3EeLWbgu35w0XKWFeCZ
 ISBbys13b4YkiKf2/b1cIZM2by5TQuoyPjHcFqUsiQ64MXy4ygJCSQerK5BA6cMOTb9A
 XHwLUX8OE/7zhifIh/j/cM6D3bbih29g3Ps3IKw6n9Yogysa2kTcBvjuwh6IKevP8iSb
 9j7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318890; x=1796923690;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DhsKLmn7JIRmSZGErPbt64SdVu8HMEFq1iyVK7RR6wo=;
 b=Of+TD2Y4g+Y1oMhziQixT2kyaXUKUypcCbJyXxvDgwB2loGu0piFaUMEpi/w3ryHD4
 0e5A8NaqCVm6+H7UX7ZlhWWvVBbZG8WkHSEWA/t0apOMqoP9K8H5ovHIbiBdTlA7tmVn
 hswFsbUQwyySHNMWsHC+q+YlLgVehvZmkNbD1DqvD4x9C3PwJXE5DyQ4hcJikKCstZHx
 rwdsHKPICoXznZFOPmKm1QnM8PcoKQI68uctni7dPJ/BV0LaZ1EsP8V7gcoR4MsxN036
 I0wctL1OsC6f5PxjKWcf1AHcqZHMeO7rsPWbII0R+Y/mhh4enNcf8CznmBX6n53T9LGN
 bNqQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF4eLzOL6Hi8dnnnGBOLKMqrsbdi1cd63XwFqY6LnrqYYzgybFu+vkNf7yrVBM4pp/owult3Yg4G78=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/i1bIVSJKB0IVPft9bLSBtMVv+SeZe4z9KHmrrReDB4LMF6BJ5
 aj93nMcLD4Wp+RaSBdQEUcY9hd+voHBttMXXKNpRwA5jFH3F0qtgVOxS/UFmNPJ4CEBbsipLX4b
 LxSnOljrvBw==
X-Received: from dybme3.prod.google.com ([2002:a05:7301:1883:b0:381:fb4c:34e1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:d941:b0:381:3a24:1be2
 with SMTP id 5a478bee46e88-3856fd5d566mr45504725eec.13.1796318875089; Thu, 03
 Dec 2026 09:27:55 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:41 -0800
In-Reply-To: <20261203172742.470932-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203172742.470932-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-3-irogers@google.com>
Subject: [PATCH v2 2/3] drm/nouveau: Fix error cleanup in
 nouveau_connector_create() default case
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>,
 Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In nouveau_connector_create(), the default branch of the connector-type
switch returns NULL without destroying nv_connector->conn or freeing
nv_connector. Both callers (nv50_display_create() and
nv04_display_create()) only check IS_ERR(connector) and immediately
dereference connector on a NULL return.

Clean up nv_connector->conn and free nv_connector before returning
ERR_PTR(-EINVAL).

Found by code inspection while reviewing Clang's -Wswitch-enum warning
in nouveau_connector_create(); Gemini helped draft the patch and commit
message. Compile-tested on nouveau_connector.o with LLVM=1 W=1
(-Werror); not runtime-tested on NVIDIA GPU hardware.

Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based on nvkm info")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Split out from v1 patch 1/2 (Lyude Paul).
    
    v1: https://lore.kernel.org/r/f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com

 drivers/gpu/drm/nouveau/nouveau_connector.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/drm/nouveau/nouveau_connector.c
index d71a920f0a3d..1e2ce2b46ad4 100644
--- a/drivers/gpu/drm/nouveau/nouveau_connector.c
+++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
@@ -1404,7 +1404,9 @@ nouveau_connector_create(struct drm_device *dev, int index)
 		case NVIF_CONN_HDMI     : type = DCB_CONNECTOR_HDMI_0; break;
 		default:
 			WARN_ON(1);
-			return NULL;
+			nvif_conn_dtor(&nv_connector->conn);
+			kfree(nv_connector);
+			return ERR_PTR(-EINVAL);
 		}
 
 		nv_connector->type = type;
-- 
2.56.1.911.g883d8bcb20-goog


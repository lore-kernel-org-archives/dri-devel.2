Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AF8606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLORsptQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC32510F51E;
	Mon,  7 Dec 2026 17:53:51 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBD0410F51E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:53:44 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so964915e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 09:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796666023; x=1797270823; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=82iyLWTmYx+yNWs7ttVRt43jOIGgroHIixHBIhcmEDw=;
 b=fLORsptQs3c+Mn+KQRJFs3c7qDqPR56GCp6dArznSev0eWE5iAcVHeEteoFxtYUdG4
 BhVQU1UgXLbRT01oRWbcJy6W+OXMbm3pwEhOJBryV+eLRPhYo4hU1nvaIwBYG0NZGKmG
 DUEEtEw4gyhlcutpJLOHVHXtDkQvBxaXW280VnvdsJIZ85JKdM2WCOI9NBAWZl7bEDB4
 pFncGIozx1402naZ34t9yMVwKoGMeR5tX39909EQdvCxSOWnvSV1kvfSHkQEc7vi/GcC
 QepCghcX8DdhG4oPMXFa5X4vsa72FL7mBXNdvGwq8nh7kwV5PatEFWDrnKdiiSio1lTs
 OMdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796666023; x=1797270823;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:from:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=82iyLWTmYx+yNWs7ttVRt43jOIGgroHIixHBIhcmEDw=;
 b=PExCmAJ9U/DZ1qMoz5KUpb4KJVpuRYkm0GwBJ323PJzAF/I08ouU9ppu/bXGLXja8j
 qP1hNCK0asGjjOsLLQXmx4rT0HcYIV6MghDJdQh79OpzPIX3yBM9UHLRgd7fWaBU9H6E
 DMPrUgr5NOp8FyzqHHwD9sMau/rz9PEqk3heWGqxCS84w6+YwuFIHpGxDdmIhgcaAOAx
 osDVAW3A4gkDAj2L/JnoIVatomfR3sdlQONPOQGE7jRO2UyERU1zk6LJvnw/Db5TP1qG
 MfHXiXo9MIuMkPSogoeQU+vpUB1ltWSS+W+2AtfVxBV4KVFTjOLwQHLsQn0TkcEcJ9Kl
 d3bw==
X-Gm-Message-State: APuU4Z/2TOfPHtGumou7lHBECKA8ogf3mEEva/VI+e9G9vbYSz3OB2YM
 jLgF+kWnYNiCbV1/QV+lL/HB/rElCxvkyh/p8Gs9TDIBsER/FlDkziYi
X-Gm-Gg: AZFdTZe03PO9I4roVcSMA+UaSlGiiaG5kt0V/LyC+vP4XUjViKqhHbrv0UmIaVSdkqb
 kWfZV49Kt4I2wQMv6FWN3/WDd1qSsbmnysBb5I6zdXaytcS6o/Rg72PDLlaiHL7RHTJatFX2O+B
 k6/AL3JQNkgwDIDpAL0uWuniRZiWjC1fUean9U8WJNEeMVK4iSFr2UHGfuyOchlVLJ/AGRW1IG4
 QPbVep/4hA+7E6TuOkXjhO13QbWlrNsC4E2X3rq8YGFXDrKn+97i4Atvh9BrlwNuD2vp7oUv9Nb
 q7IqCyk5WIuXDD8pKY7IMryGV1Jdy8MLx5vQzzvqzWJOtuwTvD/JzByajoG0JfYXhvhjOcesodC
 fm9TwCggX1+BvXXF8DrvMB40a90mYLvqv7BulAXqyjRDtIzSTyChFLEuDiohlI9ek5Wfdqtlqu6
 cX32DQ777COHGRaFXOaXGw3scnsCaf9nol7x7ccbaEl4QDA2zKbELoJYrxg4rpU6Degqj+TFaKJ
 YUK/PoCYiSshwO5NrBiIHzSgOxSYSWbdhZ7D+sFbleGjG0E1COf8ehiKQvvVP1IjkJ3vy9xeuVJ
 jbvzC3vB/90Z55AHkT8q+4hDNFK/FzOmffqVGw==
X-Received: by 2002:a05:600c:3b07:b0:4bb:b796:66f5 with SMTP id
 5b1f17b1804b1-4bc06bae0b7mr6128905e9.6.1796666023120; 
 Mon, 07 Dec 2026 09:53:43 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07131157sm108815e9.0.2026.12.07.09.53.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 09:53:42 -0800 (PST)
Message-ID: <e88482ec-e364-477d-b727-3242ee693051@gmail.com>
Date: Mon, 7 Dec 2026 18:53:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: Re: [PATCH v2 1/2] drm/vkms: Add drm_dev_enter/exit guards for
 hot-removable paths
To: sebastian.wick@redhat.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 louis.chauvet@bootlin.com, hamohammed.sa@gmail.com, simona@ffwll.ch,
 melissa.srw@gmail.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com
References: <20261205001701.1125045-1-sebastian.wick@redhat.com>
 <20261205001701.1125045-2-sebastian.wick@redhat.com>
Content-Language: en-US
In-Reply-To: <20261205001701.1125045-2-sebastian.wick@redhat.com>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

composer lifecycle belongs to vkms, with the cleanup in
vkms_destroy(), not in the crc release path after a failed
drm_dev_enter().

vkms_wb_prepare_job() now takes struct drm_connector *
(cd9e27f464e7); please rebase.


Thanks,
Oarora Etimis

Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282EF606A32D
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SpBKKv2l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85B8D11278D;
	Thu,  3 Dec 2026 10:39:01 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35F7711278F
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796294334;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=30aoAmpVMGatuTBqgM8PIDBJgIbsk2cCtxZ8UBrMYkQ=;
 b=SpBKKv2lz4nPELKGZKXJApdHvBP7fCFo+1ESXA78o2gsz67XFJnKqmnNuEnf6LR/7CUj2+
 OxuoIAGRmL4ZR10L/4ykTB48vSPkXOvDZOsVYzCGUrNgDmxI/yZ3jB+WPwoD+8QDBY0wMd
 WvpvJnWrJcHu0e83qMzyCNV4mnmXEpY=
X-MC-Rep: binary re single
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-32-pDfJVEnrPcK_X3Ju9G0Ydg-1; Thu, 3 Dec 2026 10:38:52 +0000
X-MC-Unique: pDfJVEnrPcK_X3Ju9G0Ydg-1
X-Mimecast-MFC-AGG-ID: pDfJVEnrPcK_X3Ju9G0Ydg_1796294331
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-383ec96a7deso17071002eec.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:38:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294331; x=1796899131;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=30aoAmpVMGatuTBqgM8PIDBJgIbsk2cCtxZ8UBrMYkQ=;
 b=Ibvo7eJAVHL3uWa8HrulU1ZKYbGcVdsYmYPN36yZz0u6Q8bUzD3KZNH+JRVpwORuR8
 zDUdZEP+5nSDeNS5Vu3cLIUgGfY+i49YBte8odFj25LIM6uPhsgkIKSSYfuZL3auvYgU
 UzbVc4EIDuYvOHHupYG9jzy9S9IdWudhAfXuySYxszX+VlO+8xznt2wAZrwuPEzKThPA
 gSaxJz701QCGDdVZb5nrEDnXQ7VnO6D9hv66lZ5JNOsUNdVTAaKs97n23P31xNZS+FeA
 1EtZZWGPmMHJZW1sjIuannZUx6Hxu/OWU7diXoZ3fM/HJwF3JCKCkW2oEaVcxaECmtua
 mcNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErElFPDadtJ4BcYviGPK3yMo7rm0teECBWY5JsGHXqhvMEgjNE3Y6Z5P9Zcla16WWfKShswXS3PKaGA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/79FBPlGu53bki2EgtbxbCPS2nTvvNfmAZ9HNPutRt2hbtaoK+
 BNT08jSjijmQDB7sKzlai/SITz1Ydhl3lPddT7BL3ZlfTyMZZTo22Q0tDwX/WVa7W8favHdY2rz
 6PsSwqDUN8HFefLKvW+jJCuunqKJpu5FtKajI1QOG0JuLA/7RWBjmd7kKGsn33wwO5DRX2w==
X-Gm-Gg: AZFdTZfpEzQN1oQKesXlLdHrJ3BTRV1cTdmgmjpmxSM9aqVFzwaAhnonixIS+/2RnBS
 BqpdocS1sAYrbPh5tvhy4+3PNdOLKBIfutr9zBMju7qfzb3eGBcEmE5FsW2Th2vCawrxU8U1d4Y
 UunZWJiXbSzudDW3l8bofXqjzO7y8xMw5YfiX6AkOaaMTrCJdANzBuXnsccrwZTTRF7FmAi/1qo
 rYsXQXXwXXxhPeEIyTdjHW4XSz33H2T9q14nJ+jj6QKOE5C1hasODKhjh1Rzrh6/Q/TJsZ6XmRi
 xCq7csz0QP95zJZupdJzxRcrmfcPzxVK2dJgZUeI0tk1qfP+Xyo/6EcOp37kyh5to9/bE8sz5k3
 YvXF6G95nK7dcsUJd89qPn9mKsSuJPG28JBYnhBpU3bHmZsUuqbaY4qg+t2a45uOXa62owv+vyQ
 4pQnxsKFU=
X-Received: by 2002:a05:693c:8813:10b0:385:cbc5:7eeb with SMTP id
 5a478bee46e88-385cbc595acmr37755963eec.15.1796294330996; 
 Thu, 03 Dec 2026 02:38:50 -0800 (PST)
X-Received: by 2002:a05:693c:8813:10b0:385:cbc5:7eeb with SMTP id
 5a478bee46e88-385cbc595acmr37755944eec.15.1796294330378; 
 Thu, 03 Dec 2026 02:38:50 -0800 (PST)
Received: from localhost ([77.67.24.218]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386ffc4ab65sm40176529eec.22.2026.12.03.02.38.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:38:49 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Maxime Ripard <mripard@kernel.org>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Andrzej Hajda <andrzej.hajda@intel.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, Laurent
 Pinchart <Laurent.pinchart@ideasonboard.com>, Jonas Karlman
 <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Jyri Sarha
 <jyri.sarha@iki.fi>, Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Devarsh Thakkar <devarsht@ti.com>, dri-devel@lists.freedesktop.org,
 Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH v10 03/36] drm/tests: hdmi-state-helper: Handle EDEADLK
 in the color format test
In-Reply-To: <20261127-drm-state-readout-v10-3-0259582d45a8@kernel.org>
References: <20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org>
 <20261127-drm-state-readout-v10-3-0259582d45a8@kernel.org>
Date: Thu, 03 Dec 2026 11:38:44 +0100
Message-ID: <xlv1fqweps23.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YrHM57aFFVBMdbJ0nxbzWIR4X08Dnr1TtkI_AFFQks8_1796294331
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Maxime Ripard <mripard@kernel.org> writes:

> The atomic state API is allowed to return -EDEADLK whenever the
> wound/wait mutex code detects a deadlock, and the caller is then
> expected to back off and restart the whole sequence.
>
> drm_test_check_hdmi_color_format() wasn't doing any of that, and
> reported a spurious failure when drm_atomic_set_crtc_for_connector()
> returned -EDEADLK, just like its 420-only counterpart fixed earlier.
> Since the ticket ordering depends on the execution, this could only be
> observed occasionally.
>
> The assertion also aborted before the locking context could be
> released, leaving connection_mutex held when the device was released,
> which drm_modeset_lock_fini() then reported through
> drm_mode_config_cleanup().
>
> Add the usual backoff and restart pattern.
>
> Fixes: f7235a4805a4 ("drm/tests: hdmi: Add tests for the color_format property")
> Signed-off-by: Maxime Ripard <mripard@kernel.org>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat

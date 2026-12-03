Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18C0606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FlYteHqZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DAC81127C7;
	Thu,  3 Dec 2026 10:48:35 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B7151127B5
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796294908;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=yKl4qHckgTqPj1DjteWPFhpWpPWg4BBxZMmqM6LHk4E=;
 b=FlYteHqZXcisEhJWxsfQ4CaHTn5y31Ua1IE9u5PxJ9ZhPo5l3laU1stKTuQJvlX5a1f1Ij
 Bgu38rhJmAF+BE32c7Po1Mexq+oB1bCXulXcgr3yOm4Kd2a9aJwUwXqnvVTpgq6p0U31H4
 RPb2BRIyeqXRORsFzh2tBfmh3Xtg6Pk=
X-MC-Rep: binary re single
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-77-5Sb8uCrtPx6mbbu_eeBusQ-1; Thu, 3 Dec 2026 10:48:26 +0000
X-MC-Unique: 5Sb8uCrtPx6mbbu_eeBusQ-1
X-Mimecast-MFC-AGG-ID: 5Sb8uCrtPx6mbbu_eeBusQ_1796294905
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386a65fca25so14150232eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:48:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294905; x=1796899705;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yKl4qHckgTqPj1DjteWPFhpWpPWg4BBxZMmqM6LHk4E=;
 b=ep8T7a4QOhpTHxkSTlC50X356A7IJCdLPdd0JUFSbF5Fdi8kJyn1arGvVwi93m64sf
 rO5hSq2UeGOLJU8PIe7jeK9go8/4DAF1F5UcIb+XxD9X1Hk/ART8jgkWY2OeAymXoJF+
 PVyyDd8EYGkoZ6sAI0/tiZBPvgJTyZTUa7RZn92Fz9d2Tnbg3wpNwXsUsuaKb9qjzGFh
 9XWphByVh+gSd9oK+qyNqpGDEQRTNm2IKG9LA9uS2O1IvInQNNe9cyBjA0tnaxPiD7aG
 ak56RJWp6DCLgpZNf8sEuXkGZ7PRk3NDzGZCueHhdPrfVF8GSTs0XbMRuHecGK/pMk/O
 TGQg==
X-Forwarded-Encrypted: i=1;
 AL+hErG4RXqR3qgxh6u6cdZxscO/279v9WlK/fiGN951ceA1HKVKL2c3OdRHqOXHMtqkwj/LZE/HEmoHmrI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+wcnqE1kspmTvkjfLhQpZJXHACarye68rCOLjRZZYsk5hgs+Bz
 WrtpLWWSc+eNAmC/y2Ib9PvDjnmygVEZiVxmqNAEyWJNYFMrIR3bhMJ5+sMNjN+CE5vL/BP3gnK
 h8tHx3bI+hilaVlOKE3MggikFzxOQ77BpH0nst3D82rs6XM/EWHx910eo/31SR2fLuOAAMtSp78
 kO0w==
X-Gm-Gg: AZFdTZcENviH6slKb34L1Hij+28DCkTEt8CzVYelTwr5GeYMGiWcCO3EMSXwGt7g6J0
 KaZlGt/zqEx392soGV8cHfqqmBCNtWG4zoKmEuLQlUBCqjhlaq1Hho4fOKCQ3WS7mt0PGp0d3nX
 Xdqeo2Dq2P5euBxdRuRFae1aBtCoQQzKAqs0e0WHmPQqhndtic2k1opQJIaDF7JYJtSQNMe2B7+
 RXyfeJ0+rvSdfdsQjPM4VMnPEv7GmPtqQUS7nYy1e1acUpiLWtI1eyeTl0d49WdXV9gr0I3huEi
 tUUdMN7sy7mIUFzxZvGMpfnP309r9hwLV98/C4LeoiKnAbJ8Gk4ZxHnnapnzH/MOKhQOhlxRgpw
 X1oAl6XlP/bKzQ3RLgRULuda6nYxvouiWwJKqIEKTwq6zT+vSx1SgthRcrvze+1ukmDmAFkjp9F
 mXjiOXI44=
X-Received: by 2002:a05:7300:f58f:b0:386:c6dd:261e with SMTP id
 5a478bee46e88-386c6dd2a23mr27770415eec.19.1796294904454; 
 Thu, 03 Dec 2026 02:48:24 -0800 (PST)
X-Received: by 2002:a05:7300:f58f:b0:386:c6dd:261e with SMTP id
 5a478bee46e88-386c6dd2a23mr27770384eec.19.1796294903827; 
 Thu, 03 Dec 2026 02:48:23 -0800 (PST)
Received: from localhost ([77.67.24.218]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386c7c62a91sm90668677eec.17.2026.12.03.02.48.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:48:23 -0800 (PST)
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
Subject: Re: [PATCH v10 19/36] drm/tests: kunit: Add a drm_printer helper
In-Reply-To: <20261127-drm-state-readout-v10-19-0259582d45a8@kernel.org>
References: <20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org>
 <20261127-drm-state-readout-v10-19-0259582d45a8@kernel.org>
Date: Thu, 03 Dec 2026 11:48:18 +0100
Message-ID: <xlv1cxriprm5.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: EeyyDYeIcw6W5alVVE-QzKadsLEqIvprXmN2ZMD8vhQ_1796294905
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

> Some DRM helpers report the state of an object through a drm_printer,
> most notably to report which fields of two states differ when comparing
> them.
>
> Tests exercising such code paths need to pass a drm_printer as well, and
> would rather have its output show up in the KTAP log of the test than
> anywhere else, so that a failure comes with the report that caused it.
>
> Add drm_kunit_helper_printer() that returns a drm_printer whose messages
> are logged through kunit_log() at the LOGLEVEL_* level requested by the
> caller.
>
> Signed-off-by: Maxime Ripard <mripard@kernel.org>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat

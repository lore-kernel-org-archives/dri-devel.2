Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B258606A338
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=qpB/e51Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 812C510EA1F;
	Tue, 22 Dec 2026 14:44:45 +0000 (UTC)
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6529210EA1F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:44:38 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jtyZW2lYSzMlql;
 Tue, 22 Dec 2026 15:44:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1797950675;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=SuodfL8algqLClyB8Jh5pdP622vr8OFPxhxu33M3JSQ=;
 b=qpB/e51YP/kWhOD3t2vDvCNxherlT3+D+1WCXqTqztvS0p02b9KjVS1cH7jUVHpTQ0o0jc
 LtQz6C4Ki+14yKxvqKaXKKGy6H2GY+0/bcpk4/nRy8C29qZZdlxGqNCe6xbulut+RIRFi3
 eP8e9/mFK1NTJ0k2yhJHrrXAj2LJRMHUDSb0jKnhgPFKHoKM9bn2vxKzyfxru3iUhPUE3/
 W6CY6lFw/dxyNn/81lrnwvByzDG8u3569+LolXeY8d1V8cc0StfrhP6BDCgJPwWaZHsVON
 2bOVrUyRRRBK9J8e11HoRy39HaHoO0DLcVoYtRlCafumhjC9XzrLHdCHOHCk3A==
Message-ID: <127f812b-6b7b-4c09-ba71-ace008091ec1@mailbox.org>
Date: Tue, 22 Dec 2026 15:44:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/rcar-du: dsi: Support MIPI_DSI_MODE_NO_EOT_PACKET
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
 Tomi Valkeinen <tomi.valkeinen+renesas@ideasonboard.com>,
 Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-renesas-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222-rcar-dsi-eot-v1-1-9fc83a0133d8@ideasonboard.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <20261222-rcar-dsi-eot-v1-1-9fc83a0133d8@ideasonboard.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: 31td69w6yprzc4jofhwiag3btd38xjun
X-MBO-RS-ID: 423b10977ae62d1cadf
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 10:39 AM, Tomi Valkeinen wrote:
> The driver currently ignores the MIPI_DSI_MODE_NO_EOT_PACKET flag, and
> always sends EoTp. The hardware supports disabling EoTp, so add support
> to handle the flag.
> 
> This helps supporting certain DSI peripherals which do not like EoTp
> (e.g. lontium-lt8912b).
> 
> Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

Thank you !

Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB771606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jE9/L0bI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5747A10E8AA;
	Wed, 16 Dec 2026 09:57:11 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E59510E8AA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797415023;
 bh=+6kP2XDvqnh58yPmvJc6KHhTBqvxnPEFgl3wEj2zi2Y=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=jE9/L0bI2+5+/FCkN3/ZWisup4XN/dki+LrPIqdF4OhKg62cvbLrBpvzAVTgsyLxH
 4xinF36fTFbaW5e4mjA56iQwMrN4Zm6tPq6leK5VW8S013WfSnY9otjEud/z4Kc17G
 w0AbN9Hyr34A4JwsgTzH4I+y5JGm4yzMjn0lyzH8bmpgPkZMb6Pi/lgJvDrohMTUun
 DvinLBI6cxbS8APv34WaiJ2+f+KPQPN4y7SuRQFJMl8NEHmFIYjGkCJ6GaucnPKfqK
 Ar8jLJoYy8Zq/DPgxMPK+OWUdbVYuhexMGXRp2A9HbPWqV1Ati6D+0mRMNujigZKtm
 R9zNyQv3kWsNg==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 802B617E0223;
 Wed, 16 Dec 2026 10:57:03 +0100 (CET)
Message-ID: <bff4dca6-425b-4cbe-bace-4a850e8510a0@collabora.com>
Date: Wed, 16 Dec 2026 11:57:02 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/25] drm/display: hdmi-state-helper: Reject
 connectors lacking HDMI funcs
To: Maxime Ripard <mripard@kernel.org>
Cc: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>,
 Sam Ravnborg <sam@ravnborg.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 kernel@collabora.com, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
 <20261202-drm-conn-hdmi-cleanup-v2-4-ba7d32550ea4@collabora.com>
 <ayJS-IbSPrGdVwPP@houat>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <ayJS-IbSPrGdVwPP@houat>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 11:01 AM, Maxime Ripard wrote:
> Hi,
> 
> On Wed, Dec 02, 2026 at 04:19:58AM +0200, Cristian Ciocaltea wrote:
>> Connectors not initialized via drmm_connector_hdmi_init() may still end
>> up in drm_atomic_helper_connector_hdmi_check(), e.g. when a driver
>> reuses parts of the HDMI state helpers.  Such connectors used to fail
>> gracefully: with max_bpc and supported_formats both zero,
>> hdmi_compute_config() found no usable format/bpc combination and
>> returned -EINVAL before hdmi_generate_infoframes() dereferenced
>> hdmi.funcs.
>>
>> Upcoming changes replace the max_bpc and supported_formats fields with
>> drm_connector_hdmi_funcs counterparts, which would cause a NULL pointer
>> dereference in hdmi_compute_config() for such connectors.  Preserve the
>> existing behaviour by returning -EINVAL early when hdmi.funcs is not
>> set, along with a debug message, instead of running the format/bpc
>> computation only to have it fail with misleading messages.
>>
>> While at it, fix an indentation issue in a later drm_dbg_kms() call.
>>
>> Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
> 
> I'm really not sure why we care. All connectors should be allocated
> through drmm_connector_hdmi_init(), and if people want to use
> drm_atomic_helper_connector_hdmi_check() without it, then the least they
> can do is to set the funcs pointer. It just cannot make any sense
> without it.
> 
> So I'm not sure why we should have funcs pointer check everywhere,
> especially as deep as hdmi_compute_config is. If the only reason is to
> make sashiko happy, then let's ignore it.

Ack, I will drop this.

Thanks,
Cristian

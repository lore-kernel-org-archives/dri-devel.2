Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D41606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=LpUHmzcY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECE7D10E5C8;
	Wed,  2 Dec 2026 13:08:19 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F376A10EA0D
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 13:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796216892;
 bh=NkmmmHYWojbTWR/1Dxs04raowCTK+so7S9gSa2tLXII=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=LpUHmzcYI8bVDwS55QuKPxEcAxq5lFyyzM0+tB2ts9as25wfJs38OkaZdZqQJpAh4
 M+7WyF8x90DC3Q2FTQ1+kqqiQVOwEWGJTkO5GYeL6coonJ5slhMXmdhBbxM7LTvjYW
 LbXtsJC1Tes2Q+PM1Sx41OAbHWP21BrceL/lQTunVvt8XGZM+7oejjm/ZFeVsDCA/V
 dI1BUhw/ReT6I8RVe4MTq6sdrPFVRuPbqclAELG9Z8HY9yklbkpMYxa9qhNkoc7LOu
 UYXtLySd0FVtzxyYSViWX5lhFt4NlEhJZ1bEKRny1u1c1ngLFi38uW6WYyMHJjZCj6
 iN48+qn2Mq/2g==
Received: from [100.64.0.241] (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id C5B5017E03D4;
 Wed, 02 Dec 2026 14:08:11 +0100 (CET)
Message-ID: <3d4d1b07-9a8f-4f7b-aadd-d846b60683ca@collabora.com>
Date: Wed, 2 Dec 2026 15:08:11 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7] drm/bridge: dw-hdmi-qp: serialize HDMI audio callbacks
 with PHY enable/disable
To: Frank Zhang <rmxpzlb@gmail.com>, hjc@rock-chips.com, heiko@sntech.de,
 andyshrk@163.com, andrzej.hajda@intel.com, neil.armstrong@linaro.org,
 rfoss@kernel.org, Laurent.pinchart@ideasonboard.com, jonas@kwiboo.se,
 jernej.skrabec@gmail.com, luca.ceresoli@bootlin.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, royalnet026@gmail.com, me@timsurber.de
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261112101155.47777-1-rmxpzlb@gmail.com>
 <93924e13-117a-4ba9-b243-42ae79e86c1d@collabora.com>
 <c15ccd98-78b1-4bf3-a9e9-f8bd00935088@gmail.com>
Content-Language: en-US
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
In-Reply-To: <c15ccd98-78b1-4bf3-a9e9-f8bd00935088@gmail.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank,

On 12/2/26 11:56 AM, Frank Zhang wrote:
> Regarding `hdmi->mutex`, this mutex is not only used in atomic enable/disable,
> but also used in dw_hdmi_qp_hpd_notify(). Although the lock scope is very
> small, it still introduces lock condition for audio callbacks, or am I missing
> something?
> 
> To keep the lock scope cleaner, we can use a dedicated mutex (e.g.,
> `hdmi->audio_mutex`) for tmds_char_rate. Does this sound reasonable to you?

I'd still prefer to reuse hdmi->mutex.  In dw_hdmi_qp_hpd_notify() it only
covers taking a reference on curr_conn, both read_hpd() and the hotplug
event handling run outside of it.  Any contention with the audio callbacks
is therefore negligible, and those are slow-path operations anyway.

Moreover, curr_conn and tmds_char_rate describe the same thing, i.e. the
currently active output, and both are published by the atomic enable/disable
hooks, so keeping them under a single lock ensures they're always seen in a
consistent state.  A second mutex adds unnecessary complexity and could
potentially open a window where the two get out of sync.

So please just update the comment above the mutex to mention it also guards
tmds_char_rate.

> This commit(247695b19afc) is on branch: drm-misc-next, right? I will rebase
> onto this branch in the next version.

Yes.

Cristian

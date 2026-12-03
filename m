Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF49760A3804
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q9yT/QMM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 436A2112B4F;
	Thu,  3 Dec 2026 19:37:00 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 073DF10E176
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:36:50 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so845115e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326608; x=1796931408; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iBzdhs5sGTZSSmKHYMzXtqc9Wce7hq9m+xqnG7rk7tY=;
 b=q9yT/QMMA69SnkPNb04gfGi03vZqnFpX36NdIKgTslscbKcEmxfrBFdqLfAKetOvmI
 jDJN/55GHk+Y7dunekQQOjBdrCm5uATqrtU8QJZuuYIrxjrizKGgCuj5OqkBBGywatjz
 49TsBXo05LH5phScqgMVOccBO5mqmL/wOoJuUtltkeEivVRp70bf1XLeRBgLQF1BpHBS
 3zxo+lS5W8HcyuKOFK+JfD6mxEwlhcuE6j2h12FrAIl8LRM+CrlKwhw8swH8eGPcRm6J
 laHtqhK9zD9vaMl2bvnbN2m/u0hVngwE33WsBBB0tr7ATuszohY4cCh1rvDPLDEvTYHk
 DTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326608; x=1796931408;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iBzdhs5sGTZSSmKHYMzXtqc9Wce7hq9m+xqnG7rk7tY=;
 b=jQdHxsAJihA2GSe5Mqe6qxFAY03gJgOYb4E2NkqYcAAnBk76n2GpERSGb4GbQTMVXt
 neEbHqb+Q8QhAkgj6os6ZVpAu+R35VsdteC/NAZAr85I2/k97cyM19MGnWTUsPkyrPJH
 pa7H8UCF7OY2T0DMGYnJIlOvmJb/q9sEHRbnqGM0cyJG0EB0YFEXHjGZkIjCTzbEZp5q
 BQUOqGohTVGMh3yY1wjuULa8g+ZJWIwJq6LTCiW3FqPy1RRCJQW/4F2YFa2I4AWI9RZ5
 1Ukh7K4SO0ufmZecEE0FO3EmFXMJ7Z/1aSCz4wbYie8Kx+SfSAdi1a2cSbO0VL74EtLO
 f2rQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHRO3M/0JFYZrVTmjIz0WO3vLCCZzhlF6C/B4aqc0GfnYUTMrGDd0NJ4oSQ3tlmfvCcGZxkm+7JI5o=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Whq5F0AjJn3vFBcRRquUYsBCal7ltcALH/++O+0z/4Omc0wSk
 bKoIGM+E22a4uDN7uPpL2Pu1pVJmlyOWzoE+eLBmflFhqC8e5+dAsJRKuQSVVGKqlLA=
X-Gm-Gg: AZFdTZelTMCBI28Wr0aTUpXYEFSZSO+FidolUvd4n72toLaYGCip/1jPUy3aJgsTRPD
 HLqko9P+1/JG/21nBTBLEVQZZw85N/4IPUFsEoSPe4zNhHSe4BuNP+ev/GPP/tFNGG62mE3aOo6
 nQp8z0fvbCUPUmFwbAxfYhZiUlBxeDSrn3ykZHxi64T8nrX/e7YVUrOMDkm5dBnE1jo6vsD1q0i
 BPwR+dLCAGU1lrQLOoCHCX1zU5C4zR90l3L5sR8EWv+nLpE+/McwZ6zqqNToKwyw7xlhaa7vqRB
 e1c1Ix32VcHwiZu0bb8cqUEY6KTg2/3Z3Ai3NruFEzBIdosqo/ipRUfAc+pXf7o5FuJFQjyYJjV
 FEtm8czvI/583eFgG1jmrE4gSYnBSsFqFqFes2sYf/nHyC/t8ds90sIjWml/cqKdrG60cP2IAby
 M6rktU30qLXucgMGMbU0WYQha6Rq3VVs075wq0El3XtbZ+ILHqxo+h/MbIKaK/ZTVVhCN4ecwMf
 M8TpneKgCgX0xyhNKVX92YeAk9ACFhI135mZnaZC5qsyboj8a5kx5eTi2s0xZ6h7V/QaSn2ayYW
 IzQukvv6qz/cTxDw7Rg2Kr0EM+FNV9BsdZkG/UBmZdYSCZIjjw==
X-Received: by 2002:a05:600d:82e4:b0:4bb:6847:7927 with SMTP id
 5b1f17b1804b1-4bb8882677cmr906558735e9.7.1796326608236; 
 Thu, 03 Dec 2026 11:36:48 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:36:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: jesszhan0024@gmail.com, dianders@chromium.org, 
 Hsieh Hung-En <hungen3108@gmail.com>
Cc: maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 hoegeun.kwon@samsung.com, human.hwang@samsung.com, dh09.lee@samsung.com, 
 treding@nvidia.com, andrzej.hajda@intel.com, 
 dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201043357.2064027-1-hungen3108@gmail.com>
References: <20261201043357.2064027-1-hungen3108@gmail.com>
Subject: Re: [PATCH 0/2] drm/panel: samsung-s6e3ha2: Convert to
 mipi_dsi_*_multi()
Message-Id: <179632660754.1541542.14872427041065876162.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue, 01 Dec 2026 12:33:55 +0800, Hsieh Hung-En wrote:
> This series converts the Samsung S6E3HA2 MIPI-DSI panel driver to the
> mipi_dsi_*_multi() helpers and fixes an error-handling bug in
> s6e3ha2_disable() beforehand:
> 
> - Patch 1 fixes s6e3ha2_disable() so that DCS command failures are logged
>   and ignored rather than returning early and leaving panel->enabled set.
> - Patch 2 converts the driver to mipi_dsi_*_multi(), removing the custom
>   hidden-return macros and deprecated MIPI DSI helpers. Patch 2 is
>   intended to be a functional no-op apart from error logging; see the
>   patch notes for how the command sequences were verified.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/2] drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/1930cb5fcf6ae1de638e7132e6f61f69cc7c7ffd
[2/2] drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/8eac55ec6eb82134bec6231d255d31b787b69c99

-- 
Neil


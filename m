Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C67606A325
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 23:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9TLx914
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC30310E182;
	Sun, 29 Nov 2026 23:29:36 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EED3510E182
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 23:29:29 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-386b8f2f671so5671496eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 15:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795994969; x=1796599769; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uWMReJPIf8tIJDz/PE7xfup2xAEw3Era+N6kQ2Rpu6c=;
 b=X9TLx914YnB05EAtZL6/8cRjd6ZUtxvGl4apYXfzNmR5KCjc77NmEqcB7hHe1HHK9h
 ncdBk0pmOmeKFUVQzxtE/jch9y47hCSq26zhbdTGn+HPgUrvIMg4+U181kpW/uJgsl3c
 RmS3UmMB/RBgzTrsXPri08DsOIfQ/RpDvU+RNV1JLwQVUVfQkFaBYsC+H8ujIRymYlN/
 /DqL9oyfRP5Fl/JuKG4u7vw06PD1akYel/sZ0V5Pp4BLUQ8Y6gduebp0/lDwx0ubGRLe
 Rd/pK1UHQyX+MIod63r1QS/Sxe/x7t2UiTViHKiNJ/8fp0/l3OzUyBQKlUvm9l+a/fOF
 S3Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795994969; x=1796599769;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uWMReJPIf8tIJDz/PE7xfup2xAEw3Era+N6kQ2Rpu6c=;
 b=oj4KlV0/EMOAgGCk/WVn9kMmeTl0nCtav8ymyButWF39yjRHLXofE6TbcGSmP9rb2h
 s7h/hD2noslGbf575yU4Ecf+YX+58007n6sqQIS//F9i8OHe0CQJA8SROb6yqrHIEmFD
 zUyr0aQNcb95/NxWPGIniTvSctbloaZwCdWeo6AvSUwrbaXH6s+79eR57Y40NIF9MfQN
 2SavgT945AUDwH3Wq854LcRg9tg6gvEUkbqnzHq37xyKKdju1cWvoGxolgPZPiFIQeIL
 ZnxE8Hu6OYedOJ+tuwyv2xu26i4DyVhg89qJP/MhgKBryyeta6WxZKcpCTGMIydSGzZP
 Xw2g==
X-Forwarded-Encrypted: i=1;
 AL+hErFR3aCgWIY8+cy/BUt5Gz6WmXSnEShMec2Pa54BY0rAckZx1TnpMa5/y1yA5PT0kPncUFjLkT3zDkk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z++16lojGlHky3OnZ+5viWlrYh9FZ2DhRFYqoIMd3s+IfWxwWuh
 nVC7gs8oD1qwZugj3WF0CN62nfdKjTLiQjWt8sqO2EY4j7EYJ3zVuM4d
X-Gm-Gg: AZFdTZeYrCFjlJbSOsEnibzmLr/KVWsdgBjBlHb6dXEakDaPZIZYAQHTwGy+k+97Nzs
 HnQfH1aEjpM1JIG4h2gCAfz0wiVB7HAnlORiskYXwKnMBbpnS5lEqwO2cyYl7cmHJ0mjeCx/7/1
 eJWNTjS7UgfG6pG92Qkhe05YdYQjRpN5l70F/sr6CAqSqLp2msSIDOr24U65BWGozoyvrTvAr6v
 iCxPoSOsJ392VP2rIXKEKCfo/eHh6krADuFNiDAbdJI8dtjiOwxkQw1ftqv4kYSouGZmstEcYLy
 gvJCsnaw42gvmfEZ4RVoW72kMhbjbCh7I0jLKNUENVn3B9fJHOOo9azleByrYXhsfc9F7Qf/gKG
 Cuf9Z9XyAiYZ2yBsGu2B5LEP+zwEYS6yyXNkKuYDUI20kqLp0tz1DPaGjxvi0oT7B1y0MRJj/Xc
 DEIxMrZqp32H032Po+RoENxZOKrNh+H3L3O6hUc9Ph5xu3lYZTFIpbtWtn4DJUKAKaqkKeFvR/A
 kbb+mqJoZ+U3U1Df9JQ/zxfbqj33EHZdITJqHoWnRgcQ8EC9VUS/VDhTjXJShpTGo4KJCX7LUgC
 ihPmVPB+/ZruTuzEb+xqWHtAHNew5vLlK4zX1A==
X-Received: by 2002:a05:7300:6da7:b0:36c:3b8a:8090 with SMTP id
 5a478bee46e88-3856c9a302amr18470097eec.2.1795994968937; 
 Sun, 29 Nov 2026 15:29:28 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8508:45d6:1d71:59c3:f3cb:3c30])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567abb870sm78607937eec.25.2026.11.29.15.29.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 15:29:28 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/bridge: aux-hpd-bridge: replay last HPD status on
 hpd_enable
Date: Mon, 30 Nov 2026 08:29:30 +0900
Message-ID: <20261129232930.353-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261107021216.952-1-26rote@gmail.com>
References: <20260803-drm-usbdp-preboot-v1-1-2539b362be00@oss.qualcomm.com>
 <20261107021216.952-1-26rote@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 07, 2026 at 11:12:16AM +0900, Joonhoe Kim wrote:
> On the two Sashiko points: I tested a variant that replays the status
> from .hpd_enable directly instead of from a work item.

Please disregard that variant. On resume, msm re-enables HPD from its PM
complete callback, so a direct replay runs the DP driver's HPD handling
there, before tasks are thawed. After a DP unplug during s2idle that
pmic_glink_altmode did not report (fix sent in [1]), the replayed
"connected" status made the DP driver read the DPCD of the missing sink
over AUX, which held up resume for 33 s on the Lenovo Y700 Gen 5. That
is longer than its 30 s hardware watchdog, which reset the system in
one run. Even with [1], the resume right after the unplug still replays
"connected", because the altmode notification arrives only after tasks
are thawed; that resume took 3.5 s.

With your work item the replay runs in a kworker, so it should not hold
up resume, although I have not tested that. If the system suspends
again while the work is still retrying AUX, cancel_work_sync() in
.hpd_disable waits for it from the PM prepare callback. The lock from my
earlier mail still applies there: holding it in the work function
around reading the status and notifying closes the stale-status race.
The work also still needs to be cancelled on unbind.

[1] https://lore.kernel.org/all/20261129232915.468-1-26rote@gmail.com/

Thanks,
Joonhoe Kim

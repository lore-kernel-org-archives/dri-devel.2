Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD51606A334
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fO2ZJ0Kp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B421810E9C9;
	Wed, 23 Dec 2026 00:32:53 +0000 (UTC)
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com
 [74.125.82.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 989D810F101
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 00:32:47 +0000 (UTC)
Received: by mail-dy1-f180.google.com with SMTP id
 5a478bee46e88-38aa42d64daso2256307eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797985967; x=1798590767; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NVzsKPgrYTpAyWPubqJhtJdqI5PrvZA/mUdkRofjXEI=;
 b=fO2ZJ0KpPGw33oKXxfjQn9V5CqsRSwG2tF/JrNRehmB9MCS17Rir3ooFp5reygYJ4K
 aNCLPJbGjJHCAa2Ezm3sRuagQ2Xcl3ggq8wRWP5cjM3182x1YWepTSqXbyWeEw3vL4Cn
 +oKE5W4/LsdLRqVVAxLQCdP6p+EbiWEa/hEi1Fo9qoZNywrOFMkydjkgiV07OYIvBDui
 fV7LQMtQrUPm0ItFNH33fRpOO1M5NVUOSXyu6yo7ucfg7ULRyz/Ddhth5V79mHj5uoy/
 KDydNUiKDhVX+Mr6kxbF2e/yncPvfA3AKB2SvW74X20Rh/achV92Wa9my0EZt41o84uC
 3iBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797985967; x=1798590767;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NVzsKPgrYTpAyWPubqJhtJdqI5PrvZA/mUdkRofjXEI=;
 b=hGsAGM7TMrPN01v/JWG6UbvCw5TyV6gUu/xnFLWBG5iBv5wFq1v5hmLazxvQT/lWvw
 BS0sABX2at1X1PnNr6PVSaMYdhCCl/yEcpR37Ew8hrR4NdDytsczel1IrfVTTuDYwPrZ
 UNtriYK4NJBKg1kwsCHkh+jjbTN5O6EZ4nmiMWrPnTEdcSJ1uCceDzRcvtVNuGxNrFe+
 58pM8f2leXY0bHug2K4EiXcKAHKph5iYS2SR/1nx/xOPfWm74izJ0IqcSOZj0kk//xjI
 UqSh/FIZM9KHSAnFcceGr4gYSzTc2viy3pboELBgsQttgbelwkaJxyGRD0tWuL8OFPaD
 ACwQ==
X-Gm-Message-State: AB4q+uH4ZEKgrEdz0Y9m2fjMVE4Tv69XYwdaw6hi0TVL2SI1ETy0rMx5
 enUsU0S3xjmjLzP3tPQ0J/xovncdU1lh4f3BS7jvK/zzrrx/fGT0Xchb
X-Gm-Gg: AZFdTZcoH6NGXbek92GixTDMjVeeaQdAvsspCMnFMcddBrl4rtakS1QFgE2hdSqbHyA
 +ApiFLsN7oJtTh/3o/DS56JNR6Xsoly6gvMLIE0dihU1wbrxStpnPjDyKwcdOIXQIF/nQB071Ik
 5RvNeG52cdGbsvEck66YBuu+8QNHM7oP4qu6sNydkmwWmnfROlZNTeESQK/S9iWjkdKsZHZgAPw
 lQUFfyX1SOXP6qAWI217ICSfvPb6+gBflnxIPqu5oluW90hfkXfz9olmLng6u8MSF3UiEx7CV8x
 uUJ2dCRRr5PN6+8NgBElFMUTmNaGWcexxDsYIRM42cL+xMxOTQ8LSA9kftejmaWZuSVoxSMnUdu
 SWbG7CHrmk4nEinhxduUCS7o7eF3kNsjfVkX8ok/Dd0SNiRiTG0GMOfLf8EeQAavpFBw9i+c8uu
 F5BOvRvcslS3MualOEAfGfSevTrAPh++6RNpYzbXmhsLSsETEQ9ST+F2LoxDs+q6b2d7C9+58O4
 Q3MPsmkav3hOr3fNy8maIQ0PzD0eEvW86/0tj2+IiQRs6+xVTjzKkbPr/eR7VX5D0i74lHaiklV
 y744J7D6R3kv/fUs1L5RVo3vMcgrygmq/53gmsN6K7i+7GFxFETAHiJW8vIzrFOC6fv/zjVYgzG
 6jxFWZ+U3eauuFqiQEW60yZeNfyIU
X-Received: by 2002:a05:701b:2084:20b0:1b6:2b65:a576 with SMTP id
 a92af1059eb24-1c9b8091ee8mr4138474c88.17.1797985966632; 
 Tue, 22 Dec 2026 16:32:46 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:5c70:4857:2193:507e?
 ([2600:8800:1aa1:b100:5c70:4857:2193:507e])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160d18635sm35594707c88.15.2026.12.22.16.32.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 16:32:46 -0800 (PST)
Message-ID: <4c5f0766-7f50-49de-842c-26280031fd71@gmail.com>
Date: Tue, 22 Dec 2026 17:32:44 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] drm/vkms: Add KUnit tests for packed RGB format
 conversions
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
 <e8293b2e-f0c1-4f6e-8784-c2d7140e5609@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <e8293b2e-f0c1-4f6e-8784-c2d7140e5609@gmail.com>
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/2026 12:54 AM, Oarora Etimis wrote: 
> Put the converter pointer in the parameter row and the format name in
> the case description (like "RGB565/red-only"), and one test function per
> signature covers the whole family: u8 read, __le16 read, and write
> (expected bytes and width in the row). A new format then costs one table
> row instead of another function — that's the reusable shape worth keeping.

Thanks for the review, that makes sense. I'll restructure the tests
that way in v3: one test function per signature, with the converter
in each row.

Thanks,
Sidharth


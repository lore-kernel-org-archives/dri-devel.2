Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D62606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1iisM4q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A6C910EA93;
	Sun, 27 Dec 2026 17:20:16 +0000 (UTC)
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com
 [209.85.222.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3C4210E823
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 09:49:13 +0000 (UTC)
Received: by mail-qk1-f176.google.com with SMTP id
 af79cd13be357-953962ef897so475560185a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 01:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798364953; x=1798969753; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tnHBl/sJhEGdqTgGngPeDTGGY27s9sgjAMRyySXRAxE=;
 b=X1iisM4qo/XzQZopAUsBCYY/5La9RAZRsxMGrRO3Nw4S+swkblkG1m9wkmrxoWySfo
 253xM0obo9J7zqikutDyoPV0zA77pOTRJZflMMSE+l8fYq011tH4I2MzDznf8YDAZTIg
 AcHhxohxx2+4j571CgQkP0HrGMU0oV6a3fjXuWUK00dYVnoLMx1bmddTMWe19Pryku3X
 KfutZHw+F8Nxhs5GBb3lTiSoRFydCdJ/TDRQNOk8ZBSJqef1FOjhSy+kJ6LISaz2qKIM
 RnZRbhiljfRy7uGbNp4CRXI0+B5nl5o9C2ATi4GMn7t2O+suTPY9u54TX/3EyWRqB5oY
 gQrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798364953; x=1798969753;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=tnHBl/sJhEGdqTgGngPeDTGGY27s9sgjAMRyySXRAxE=;
 b=k38W1g5aQ1d2DMCs0yQgl0kWAmKmiYszV/Wti+gHA3NTgV2hfWAOcKAkeaJevIeAwn
 9cmfwiM+jUgwT8l2naefQ0jfE2T1iGfDVPc7TE6NiP7naomi0Q8kFcGLS1twb1JnPgLv
 IygaeqZW1jzJPOpdeUENTgqk14luV7arPWj/eBkMZEl+nJg7c/zK126uo55tCjGd1/E/
 TnDK4pQjthMwEx+6D5TTR9bcud3ndlFMWnlKI7wAWfTAcZK2EJVyDBDaZRpqTjBrxNns
 jerShDHuealjKSDEe9QNu7kMaIN7NCam6FU8oAOQ6Vp911rt9rIG+v3rY0DbRacuwXwl
 zmIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG1qcfGcNWaCgvyWPIaSDZQfI0MGLDhiDI3/7c+bUnnPE2B+LiIUUOvE89MiF6cjU8GJUotJz9V2EQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEXgqXtQ1YO2mJjwhOXMsZKk7foayouRXTmgrfRVQtqXc37AW9t
 o80ITyErkCK+W2dqIPQiMD7/arD1cc5iUs0a8uAPV3R3I1pT4IWzwOaT
X-Gm-Gg: AZFdTZepR/jfXQwf+eaGc80SngCVWSFOHlmbUYyEBwKuDYHCIW1ih+IYo9h5ZUequcr
 u6ZEyLKqkfEl4r4zSGlBTNMYbsl9YCueBwNMg9i0dGeUcJpIQEYrdZM+jz0EH3OqCzaZ8h4c7Iz
 peSA9ZhlKq5y+AHyVjtSO1/VVSPmN3sVzaajMetpw5tpIQ6LzEcIM0zpYE0RMeVoHVs9VVWl3Lj
 IyXYPTd0n5898jkkmQQ6m/eN9LkjGNJyHq0KeA1YlhX96q8q6sKXXgE/mjCnbq/HcoUhvlO8Ys2
 4wdjd7eSs8RA0XdJysqBDU5W8ukAURCMtuYCEiPiFDKoILRJ/VtpdpxzNo3hEPzPFcR9JVFiYLk
 29xppofYofEfbkLySYtGUKDHngjtwRB60HPdNwl9mBMjmEzyFlann6a8g85wg8ijdqPOHp7m1P5
 4/oUzAgRnfmZvEpn/Q7Y093HJJTtQuO7r05mDM8FCS5SZ5pthsGShZRB3iJeTEst+9MABLOlF55
 Omk1IdebqBxDG0V0hlA/+YCSPoj/LB1OFI6JKIH7auN1o7DP8wpq/NXddiDlCgCHPM/2MvUY1xP
 vj7KKNFTjSqA338ycn5BQZcZH7mG4rRVbl4kUXS4KDiYqksO5Rt5YQima7xxLVcxd8RpznnX5en
 oO3ewmJq5ddUZRKRntprI79t9sNej/nO9os0KVuwx3AWt1ikAfyeOGpUPiJot6y26o6DJLyVyGa
 F5mzLv+ASzIzBfc7Cv2lmrGQFZV9rQ4E4DfBbhuNbRpt5e9t8Efccs4A==
X-Received: by 2002:a05:620a:1714:b0:953:83dd:d0aa with SMTP id
 af79cd13be357-9562a6c5ae4mr3211633985a.24.1798364952817; 
 Sun, 27 Dec 2026 01:49:12 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca.
 [137.175.139.47]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951def4cffasm1926812185a.8.2026.12.27.01.49.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 27 Dec 2026 01:49:12 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <0c3186ca-6e2d-4c7c-bfa4-6b0e60e8b530@gmail.com>
Date: Sun, 27 Dec 2026 04:48:40 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/msm/gem: Don't unmap shared buffers from a shared
 GPU VM on close
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Vladimir Bely <vlwwwwww@gmail.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <cf4cb481-f091-4696-b265-9fe3c63f799b@gmail.com>
 <4b5c104d-0ed1-41cf-9915-63a80c2a2b0f@gmail.com>
 <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
Content-Language: en-US
In-Reply-To: <0e98b021-6b81-49bb-95ca-3a91547e4431@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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

Please drop this patch. I missed that Vladimir Bely already has a fix for
the same bug, at v4 and with review comments from Rob addressed:

https://lore.kernel.org/linux-arm-msm/20261204231058.699120-2-vlwwwwww@gmail.com/

Dmitry had posted one in August as well. Sorry for the noise.

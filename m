Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABAB606A336
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoiOrzEs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86A2B10F13F;
	Wed, 23 Dec 2026 08:48:44 +0000 (UTC)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9342D10EFF0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:23:02 +0000 (UTC)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b83df6b9baso370918a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797949382; x=1798554182; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :in-reply-to:user-agent:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SmsuElda3ENWz7yJVrVbBPo7JA8Xp6xCU1+dwsV1+sI=;
 b=eoiOrzEsZu6QhnbRk5TyYcXiu9s/8wnQ0LhsClPVRKZYZhP9TzoGbvMWS1g4Xl8hcs
 bm0bF1LF9C+2DI7/QUMEqPTlobb6GDh/uDkkvwR43HFmume0eKICjZMl03eKcUB1mihl
 1dJm8Mt3sFqqxsLGxsqtdPfHxXrbmiIdnzahkZ3EPK+PJMtcspogvuW+VuuoBO3SYIb4
 i7VhScx3yZqLjYebzd3rze5yIf5RPC9vkSsobMSVs8xXTNg7FwVVHXqBjnH9DRAtaRZr
 yKB+jZ86SmcDTfOrusdsp2+l78GPcvX/hQ9Iph/i+1J2CsSF2gQNONBlBsuUK2ep19uk
 Y+3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949382; x=1798554182;
 h=content-transfer-encoding:content-type:mime-version:message-id
 :in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SmsuElda3ENWz7yJVrVbBPo7JA8Xp6xCU1+dwsV1+sI=;
 b=v01FK/wtFHz/tlvatIbq28vipDtW2BsXMq7162YaoId6Gh5QdWbxfh7yp4PJEXH/gj
 5ROGaKde8seFzI2eVp7ILil22ZpoGFmh1P36nF4wWNvXj4cqOfFULLgHY1xueYSbVaLg
 R1H2lRPAi4lHaSBihsxAOjz7fPHhdan/eR4MBU9gdyzIvi6ouZem+Co47KESCbgzOvH9
 ub6nL4+epVA/C7YKh7CASQeGaA7zczcDKSKmQfVzS09SReERnj6gW3inODaroU8gP6Pr
 gTaPY7wyLzJ2cr3Qio1GjnvkV1KCSdNZS9F7OYbChtsEvfox2d9NdW3BFlI4Tbg6mVJO
 ZD/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHcBEjCkYI6bXXH6gVRfJTOZuDEFEZqhnGGYp06SzWXM1gYt3w+MK4H4Z+lZnpsQG8haK8Vi3Nxjis=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFIp8tfTXarhel20A+Wrl7QFO8xriAaikoFswvOw17u15Qc8/fv
 FsJHX+eAnPEMjFIxESsrksspHSuzMsEakxNEEUfKDurNoGMQZDEvwAL1
X-Gm-Gg: AZFdTZcOFdbKQqmqa3vJF83qQuvP9/DReJqMm3T8CiYvueMmzihYXw/5HEaohu4fNVw
 NT+0HjjB/Tr/4LkQ8Lcb4y901Ghgm1JmBdUNWjo9Odca9WmTMdbRUlbjbvXXZxJ4GPOKfSr/x+n
 ly81/hQKXcCGqXiaaYgTpYXVODmcS2vSuC1KQGLVRlqRMmEDnQlRr5zVrRT8uVEwitxYEcbEeUG
 dk6mScp55iUWhs5yswFrIiuXO6Q/VrZj5AQ9h5F6ZXIDsNPjrJbdQ3qGjXxOtl+FTCftwzSh0IG
 3QL4QrDfx8Io8yVj8pbpSeWbhCcsAArNj7i0Tcz5+FQ8QE/HqxRQblRX/YkWVm3cT12vHaWPvWo
 Yu30LLXPMiobhJ/NCae965I4ffkL0hIzdTpglndNGDnOzZsvUzuxco0HDiYNWOX/1nHvElDi0Iy
 NDQZZeEqFCbmazSbdtD3utljlu2WIZ9qY25eXpUslXucWYfgELFvA7NWUhVraDAc7p5HQbEtJQN
 k5Ofh0aEOMFdC3BurC8D1xnJfS8H4n7og+712adkHqjxtVy/tKrlR6rk83elQPZNsq4CVpmSbNK
 Ae+GW7w+szk5L9Ase08Id+zyH5M6t283/oeImgnqv6n2EvMCvx+LRTSxHx//c6AwGw/ya3R4pc0
 =
X-Received: by 2002:a17:90b:224c:b0:3b4:691:d073 with SMTP id
 98e67ed59e1d1-3bbbb7cc9c2mr1971478a91.55.1797949381861; 
 Tue, 22 Dec 2026 06:23:01 -0800 (PST)
Received: from ehlo.thunderbird.net ([2409:40e2:11da:ad77:8000::])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbbae813c7sm4146801a91.8.2026.12.22.06.23.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 06:23:01 -0800 (PST)
Date: Tue, 22 Dec 2026 19:52:58 +0530
From: Sourav Nayak <nonameblank007@gmail.com>
To: devnull+advnpzn.proton.me@kernel.org
CC: advnpzn@proton.me, airlied@gmail.com, alexander.deucher@amd.com,
 amd-gfx@lists.freedesktop.org, christian.koenig@amd.com,
 dri-devel@lists.freedesktop.org, harry.wentland@amd.com, simona@ffwll.ch,
 siqueira@igalia.com, sunpeng.li@amd.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_drm/amd/display=3A_fix_bac?=
 =?US-ASCII?Q?klight_control_on_BOE094D_LCD_panels?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261222-boe094d-backlight-v1-1-df358bca0677@proton.me>
Message-ID: <232CDA72-C170-4408-9907-621F66320AE1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aadhavan,

Tested this on an HP Victus 15-fb0xxx (8A3D, AMD Cezanne, BOE 0x094D)
running Linux 7=2E4=2E0=2E It fixes the backlight regression completely
max_brightness returns to normal curves and brightness works as expected=
=2E

Tested-by: Sourav Nayak <nonameblank007@gmail=2Ecom>

Thanks,
Sourav

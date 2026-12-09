Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCB6606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzSi4hFA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D49F10E1F5;
	Wed,  9 Dec 2026 12:22:33 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D014911224A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:22:27 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-94961b68685so83825185a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 04:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796818947; x=1797423747; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Bd9Z9XynVjbT4NQMX2sdL1H57yqD4tfTrlLx5SPPfIU=;
 b=YzSi4hFAn+4BEGAyjORqMumsOPaeNzrSC+vASVBYEQm1AESj2DKjOkRXq+L94gGJ22
 tfTn9QoBRFL6vI74uc/xF5rIfKDt3XJIB8igTp9mJBnes1CJMLVNvM9mNNLviY12t56l
 cpnyhRFnEqQ9YDe3j3cf+HXA51+P4u19o2EFHvdNHDMcih0acGXXNxhZDhgJGG2TFeFa
 /m2MOykULgbxOcDKM1Elyl7bM87HyhlNvEA+fuohM3TXs33fuziak3wBeZWoIDpa7rND
 g0iHY0/OAq9juRVh0PLo6lxVGSOixoZrxIzC37BOGV5t2AJ+UzHs78MDD3g1lPK1uiCo
 BWnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818947; x=1797423747;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Bd9Z9XynVjbT4NQMX2sdL1H57yqD4tfTrlLx5SPPfIU=;
 b=VWX4d+doS+BJf+GFnxnvExD2V/3vtnuHm6gdZBAhJIxzcBLBoLBoLuLUsr0X9lhL0c
 pZjWDh2Yn/ku8tsW9ZWAxEBstR4MhYbcfzX6FoynaE47W3PauDpxQElOPlR1ir42JYPU
 DbMglVXOVyCuC9BEIsQjYnx4EnYeZTQDZW+bGYGxRVaqH7RfMDrGjFPeXVeSYjRGHdAX
 AAlJwDm3ZVBYHH2/lPMlwgQQwIt9h0vEFFFrAT4dHcIxcyF5ZlewL5aLAdoxUu+tpv9x
 QwjniSHkgp3t23zwWJZGlxtovTIvUGYejvMn16jPZIj6agj9xl/MRdWbgXM8+NCgDEQJ
 Lg/g==
X-Forwarded-Encrypted: i=1;
 AL+hErFogQ7yhSxQ8feA1ZmthTpIYdgK44PFvOFLh3KOEsADNHFJyYEnZa8nd+KdvZ24KQUHYJy8vdvxbqc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z92xC0bFagwrba8f2YPi6D/Ocf1SoKJFG+gbOFlZcJ2erC2W23G
 0fdb/5P6UZKD7E/XDdm6aseFVPFvwQze1B+08h34nqBvwdTDxeakhWcX
X-Gm-Gg: AZFdTZdBFvdsbUB6kLIJcUtosJ0v02Tz9hREgCWew1wTw4c3nFa2LJMXmNiFcb5m9S9
 9TroyAZX4sgVc96C32y5z8za5CwwqsE2ELXTf0viosTnqr21JKUpPDaTsGyZzAO8ueN2XXjbEBt
 yY3OtjqwhJoio7xFsxjZe+2F6iFo4iihghGeZ4Y8sta6IDaag6r6LYSlJhGYAcn9fXKEfeQ55ME
 tbm+/A7jqjh/YEI600JmqlwaVjjaVjsKVq06dOpRCXFDR/ceRelwkaBoMGEojspySutjSaoak3H
 Kpyosl5LCNUfGDV81eUq0ILeI+cpdXEYmxO2k5W8TKY3cdcCOytSf/s7dp896FJIdRR9e3Ozy0C
 bmJRu6LY7H0zCmDPVsVOi8eZV+bL3nWjjtJPFwxS31GoykzNGVIvQ8abPNoVvkUvlU6R8sXbiUh
 UeJ7NOVYEYd2aI1VAiGy3MVGSngB1TpY88PpOoD7OIFsCgN/9DfoRQJF7WWa52qYAuKcVL/XkeI
 VTHRaVE0hpMhkWyfRdSzSuel1Xga2oOVdjwlQox3xLnccSmJDUFKVhxY3oQjBi53s2L8h5DNhhk
 jQaYm2tqGPZAMBSpUZgjiChXanDXM7W3xK+RKagn27YbRAgev8SJNHLXTHgGiYO1qKFZXLnHtnG
 EOQ81V/Z2KfSWrvoiwIiI8HjMXSl3iZ+i099gd2Ml2bdQMYOfKIz4Pp/ivgsbDrFpWOtx53uHB3
 JLeoqWU6W9J8nruta3FE5GFIpNXf6xCQ1+pVmC5PJsMcNZ1uxHrE/TGWE75bShFDC5kraGtAhlU
 0W/WRfw8iHJBSgADqWxUWoPzGhQy6YJY1w2WnoAsMughw==
X-Received: by 2002:a05:620a:3710:b0:93f:22f4:f0cb with SMTP id
 af79cd13be357-94ac2e846c9mr489287785a.43.1796818946530; 
 Wed, 09 Dec 2026 04:22:26 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net
 ([2600:4041:5046:1a00:75fe:a534:bbc2:8c07])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ac4331d07sm166046285a.6.2026.12.09.04.22.25
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 09 Dec 2026 04:22:26 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dp: don't fall back to a link that can't carry
 the eDP mode
Date: Wed,  9 Dec 2026 07:22:25 -0500
Message-ID: <20261209122225.85723-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <1fac09a5-6f30-480a-a988-930202ad5d17@oss.qualcomm.com>
References: <20261115000021.78869-1-jesse.casco@gmail.com>
 <1fac09a5-6f30-480a-a988-930202ad5d17@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 8:33 AM, Konrad Dybcio wrote:
> On 11/15/26 1:00 AM, Jesse Casco wrote:
>> +	return (u64)pixel_rate * panel->msm_dp_mode.bpp <=
>> +	       (u64)params->num_lanes * params->rate * 8;
>
> I take it the 8 here is a BITS_PER_BYTE?

Yes. After 8b/10b, rate * num_lanes is the payload rate in kB/s, so the
8 turns it into kbps to compare against pixel clock (kHz) * bpp. v2
spells it BITS_PER_BYTE.

>> +		 * An eDP panel has one fixed mode.
>
> I'm not sure this is precisely right.. Dmitry?

You're right, it isn't: this very panel has 120 Hz and 60 Hz modes. The
check only depends on the mode being set, so v2 drops the claim.

Thanks for taking a look!

Jesse

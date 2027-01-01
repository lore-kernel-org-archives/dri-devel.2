Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4778B606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yp67hzBC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EEBF10E9D6;
	Sat,  2 Jan 2027 10:48:05 +0000 (UTC)
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com
 [209.85.214.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F60910E1F9
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 06:55:31 +0000 (UTC)
Received: by mail-pl1-f170.google.com with SMTP id
 d9443c01a7336-2f7eac4cf53so6654035ad.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 22:55:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798786530; x=1799391330; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:subject:references:cc:to:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=S9cDK27aW4rdRp2IoWeOsR6a1Xzb1qiLq2YPVwFVqPE=;
 b=Yp67hzBC1g8+rrn0wByvyxa0tDNmsqs8fZK7p00JtOlfXoHOYGYKJjIoDwKpL48huB
 q4VLIMvZ6o72EJlcLU55N6W1tIIdM1aLZ2kr35ojHqb9fDRewkPeKhKrvhYkUmjPYgA/
 Pp0EpNld/Mbaqtlt4Zi++xvcc0iLGYgqOkfyMCJ2LfFGsMovYqFlTeZWATtqvChS8Hp8
 9Nqt+hpwk6ZE5ovaAMCAeEYQ6e2NtmzTH4OrYci7gWNxWQTY3pXdtej4kmfdQQ2+2gLw
 4LM3HH+9nJPvfyx/wRTz5GtcX74Rn0vV3VmvJzd/HSD8jybycBXmBwbCZSZ60DnZB/wX
 7i1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798786530; x=1799391330;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:subject:references:cc:to:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S9cDK27aW4rdRp2IoWeOsR6a1Xzb1qiLq2YPVwFVqPE=;
 b=b0GReCRWXfEnx81cZkCmAYXzW8owi/+UWxJU5wevj+dpTJDX0gTYdQpifkZaf4gcfZ
 CI8jwcusvJ9S7Fa6Iv5HbxDG4t79JJsUMr5OGQKHG3D8IRCev2JndlqDzs/sQKkfaEOJ
 mfD7gGuXu0PajROenfzxMt0u5AEubI19CmVUqbsPPFEw0SvdwkAjAnmWBMmFgVQJ9qsS
 +LsYNQTf6sNUDVuI0/zzqQC3zwfRWRcTwgpKCF5zEgD7hjqUBHJag00cPHr9nn0gSwhC
 p7ZMlPUts0a5O+mZYUvbCrN8xvd9NQIl5JkVGGK75HLS+QfBOtk8Tm91kPYyyqMClBSd
 Q5Hw==
X-Gm-Message-State: AB4q+uFaaRa4o41e8LAFzu9Oy5NHujj5evNs9YfAGp+uUI+IAUTbKf/V
 fiQkkmBddYVMa0OSsNgkuk/x4+fd37/fsQIaPSCNtm7XtKFcjfceZXFv
X-Gm-Gg: AZFdTZeTaYK3KustwvG4N0VN3HTP2ZjyRWKkp8QoonWTDUqgzBm9pSj1AwAjG3XqLAR
 eh8cXvb8t7YKDrKelcgzCUGTf5b5hUq5zHYUOTdEE2aFmyIv1QNzAOKRnZUWMd/t6yb19MIfYOC
 fDwsiZUSH402xR8kfUA8KJO25uM3zzq7D3lpDaYlhBQbUpZBnIlbAjLp/tkSfcq0SRoonyLwVfL
 6oaGzp5vv6j+uX6LegzvEXalgU5bHya5XwdlcXbC63MVUI/VpiERiITgf7vG51aqH+12MpvtoYh
 v0Bc0c4DXQOG37p/uqlDFL7I2uBFp88NV1PbkaYcVDbZmyCJY8Ex67cNv5w3vgbOqMV4qq14a23
 hmmM+PpHix3o9z/608gldzxOF94OdPXDHxPquwprZXmwSqqfm6kSnA+03PJsOSr1OziXo13aB6h
 JHLkepTbQ6CsCJJ15sJRHvedyF8GLQlAqJqlz8EesG2TJxtzuTZPnyMH0OU/dWC2xMGSKDDnVOI
 JPXAS2aGB65WUGIr9d9yHB/vjmjB32TG1rZLGLNmCV/ty24VPgyp5x4yXJzy+v4rDjhw/gRcIwE
 Q1hcCobi1T39CS2s2QlInopKH9BE+t+oODztvRO8f4dNVVb2QM11f7ZAS9Oq0mdPSVLS5SwVYhh
 xvOJfig8tRBGJ8iRp0h2ZEw==
X-Received: by 2002:a17:902:ef4e:b0:2f7:2cbc:754e with SMTP id
 d9443c01a7336-2f77233b52fmr409274365ad.3.1798786530550; 
 Thu, 31 Dec 2026 22:55:30 -0800 (PST)
Received: from [192.168.29.105] ([49.36.209.215])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f8a62b0abcsm24598095ad.55.2026.12.31.22.55.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 22:55:30 -0800 (PST)
Message-ID: <79f3801f-cdde-4044-8209-095d953439e7@gmail.com>
Date: Fri, 1 Jan 2027 12:25:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: sashiko-reviews@lists.linux.dev, nat@pixelcluster.dev, dev@lankhorst.se,
 mripard@kernel.org
Cc: dri-devel@lists.freedesktop.org, cgroups@vger.kernel.org, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com
References: <sashiko-outbox-294534@kernel.org>
Subject: Re: [PATCH] cgroup/dmem: Respect protection if only the root cgroup
 is shared
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
In-Reply-To: <sashiko-outbox-294534@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does removing this early return introduce a full root CSS tree walk per
> buffer object during TTM eviction?

It brings it back. Before 3d33e9c726d6, limit_pool was NULL if no limit
was hit, and the walk started at the root as well.

> Since page_counter_calculate_protection() only depends on counter and
> counter->parent, walking just the pool_parent() ancestor chain from
> limit_pool down to test_pool would avoid both the full tree scan and the
> unrelated cacheline writes.

Yes, I have a separate patch which does that and doesn't write emin and
elow. I'd keep this one small for stable.

I also tested this patch with dmem.low instead of dmem.min. On v7.4, 51M
and 60M of 307M are left in two runs, with the patch all 307M.

Rahul

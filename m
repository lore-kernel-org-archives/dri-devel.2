Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7287A606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 06:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=csA2KLYK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFE1C10E0C4;
	Fri, 18 Dec 2026 06:40:56 +0000 (UTC)
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com
 [209.85.210.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 004D910E18E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 06:40:50 +0000 (UTC)
Received: by mail-ot1-f47.google.com with SMTP id
 46e09a7af769-86448194350so963679a34.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 22:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797576050; x=1798180850; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WXGNWN/If4L6N1vTP2ifMhu1spixsLqaZPLP6YSITSc=;
 b=csA2KLYKuzMT0uqxJXdkcqduA4EXiOCwbxb5M8jFn9CbtSxy9iLDAqg76A6ukO4N1f
 btArZCp3KiUtHAMPpKsamxGH4O99CeCIgkMC6inP7+dUJAh4Vui3EGDKvtPDpBaYQN+k
 E1m52x19sW/2xdgoezsEEabExqvQugtSmsgh0zb3rzrbxp87Nfo+NhgcdBlzBA35NQym
 lHYdYZj5IWF3DXkutiYqwrEHwXy6U63k3xqoigbcKn9fSOz3Ay705Ju3FTDo2bMaWz3X
 qlRH1Ll79iCsZ+yHs0wOCO4+yBjifjz3l7GJXHtu4WtrApEAMwtZHWc3izLItq20as/C
 T+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797576050; x=1798180850;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WXGNWN/If4L6N1vTP2ifMhu1spixsLqaZPLP6YSITSc=;
 b=Aq/JzgVlkkT1wJ9TGuFHUg5dggs6vqFHlnHgTSVuOI3vSi3CsWfkc30D7DOo3YaWDn
 Nzifx3t1kehZsSDO+tGDei3gGAhwhmW0DmgjYeaiQzA0g53jHnehwUK2RAz0OCATsNpk
 8G2wPXMpguzgIXmtgjG1LHqtg7iCbnejrjY/z1NcjQYBgCZdW//o1kngJtozE50vg90Z
 d0PfZz+cvdp1q3gPqj1vpTBKVa0GMscfhFBNQALrYSfow+Oys43Tf+BJLKCrfOM/fsKi
 Tqu+8sg2sn3SLUbFo+BFWg8lRjgKWYq28q+78orXD95RMhlzoQWt4aw0+MMk8H+5EGFh
 SUSg==
X-Gm-Message-State: AB4q+uGf6UfYldK3gIscb0SKo4iRaZnTOU63vlXJgLDCHvZv1GdqHDfp
 omLKQakQQDPhiW7Bu/GxElp9J3eEHY/gXBiRUo1hont0GKmGZdTX//R1
X-Gm-Gg: AZFdTZczHxaGXXj2DHS5wcRCD2V2ndo8qEMhr1ls+pIZEeOO8155d9rUHEY+XvJL38D
 AN2lM1T5jkdCJZ734cuYcYWDUqaoEJtF7PqqR3m6oV1wnYvaloz+oKB+IOvyuvdpAaIc/x23/+r
 bivRmEsPeELrLhmbiYRy1ceCSxeyts6Fr7HY4etVM3B4w7z7bbBNn8T70Pg1VK95YsGH1n+El3U
 L+DOPSEIfMl0k6/m77qJC7GiwaAjQku7C44QKSlJJDvq3QZP8t4ljSQuuMo8Pq58gkEX94ei22n
 1osep8XrlGZEXDYJekYniFCvKLOIEv3PgLAIeIERb3+R0VgW8lo/ber7tuLDdC+/YnmHgs8Von8
 Pmg5Q/e8eXxIqLyFCae39c88026MxJQ1buRWkyVNajYNsuuOYA0YYMmaBOlTEty3V3d8y9YEn7C
 GTTtnb8w25olbdjqd3yb1u6dsvoJGOn/vYv+Ju0RPKLb8TW+770A65uU7Prlj9R/pw3E2/XHksi
 DbPAH3UIt2Tx8CXQQ5TMTUwmAJFsOeIkzSZtG0faUMSk7XK4WhTvtg/xTFYh5PgyXfnvlTcjtVE
 xwQTu7pnWvq7cKJSE2F6lV+UPU0x0vropsYqjsJdszduCtiAtma/+0SZMmWGInio2favpQmdaAd
 4mXT1G8p6jwF4D6mJlXrqTaeDjJTg
X-Received: by 2002:a05:6830:2641:b0:862:8364:7962 with SMTP id
 46e09a7af769-866304c123cmr3505815a34.23.1797576049893; 
 Thu, 17 Dec 2026 22:40:49 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8?
 ([2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8659614673bsm10821745a34.6.2026.12.17.22.40.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 22:40:48 -0800 (PST)
Message-ID: <00e941be-1610-4357-92e9-4f481da0f603@gmail.com>
Date: Thu, 17 Dec 2026 23:40:46 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] drm/vkms: give every composer user its own switch
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>,
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261119-composer-v4-0-5973fc9296ee@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261119-composer-v4-0-5973fc9296ee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oarora,

On Thu, Nov 19, 2026 at 03:49:06PM +0100, Oarora Etimis wrote:
 > The composer has one switch, shared by the CRC reader and the writeback
 > jobs, so either of them turns it off for the other.

Thanks for pointing me to this series. It also fixes the bug I reported
in the other thread: kms_writeback@writeback-check-output timing out
when writeback-fb-id ran before it in the same IGT process. There, the
previous job's deferred cleanup turns the composer off while the next
job is pending; with a count per job, that can't happen anymore.

Reproducer, on a freshly loaded vkms:

   kms_writeback --run-subtest writeback-fb-id,writeback-check-output

I tested on drm-misc-next (e46572d1a0d2) in an x86_64 VirtualBox VM
with IGT 45b7aef25, loading a fresh vkms for each test, with and
without the series:

                                          stock      with v4
   reproducer (3 fresh loads)             fail 3/3   pass 3/3
   check-output again, same load          fail 3/3   pass 3/3
   full kms_writeback x3, one load        check-output fails every run;
                                          with v4 all 4 runnable subtests
                                          pass (2 XRGB2101010 skips)
   kms_pipe_crc_basic, then kms_writeback, then kms_pipe_crc_basic again:
                                          with v4 writeback passes and
                                          CRC still works afterwards
   rmmod right after writeback-fb-id x3   ok         ok

No warnings in dmesg. This also means the
kms_writeback@writeback-check-output entry in
drivers/gpu/drm/ci/xfails/vkms-none-fails.txt can go once this lands.

One note: the series no longer applies cleanly to drm-misc-next. The
kernel-doc of struct vkms_output in vkms_drv.h conflicts with
9c01914eee08 ("drm/vkms: precompute the gamma LUT for every channel
value"). git am -3 resolves it automatically, so it's only context.

I ran the same tests on Aditya's patch for the same TODO item, with the
same results:
https://lore.kernel.org/dri-devel/20261129210542.53757-1-tipreaditya@gmail.com/

An AI assistant (Claude Code) helped me investigate the bug and write
the test script; I ran the tests myself.

Tested-by: Sidharth Saha <ssaha2000@gmail.com>

Thanks,
Sidharth

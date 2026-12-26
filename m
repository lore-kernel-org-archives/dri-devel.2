Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AC9606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0qAcCuH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DF5B10EA4F;
	Sun, 27 Dec 2026 17:19:58 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6A1C10E17D
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:09:01 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so2653061f8f.1
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 03:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798283340; x=1798888140; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:date:message-id
 :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LmG97eWY7O7s5MLEkcYfUJwVU1YhPRmBGVR7Z8nbUdA=;
 b=p0qAcCuHaCwvoDtL9orpdw4pnSx/z+Ij6INioxNB9kh+8U1v5U2Dd+avpaknkvuHV3
 Xgbqy5nQlC7sPn/xc5RGfQ8cdHqvIOTxoBDOVLy3b1Q3GbwuMVcDSv/TFwDQTwWMEnmP
 pFdDdhw3DQ9Jk3+5fIeu52gsjnl/w/XsT9jJyc7XiWlRtXG3NMdk09zYCIVkz+9m+wMN
 Hfb4d6NN0nQZRi2VaOUy5xUZ1nU4Kxy0F9Msw8lg/C76l9txeTRd9w7NE3SWlxbw2lVg
 RsT6MsVP2+DFjb5jSisDeZpa1NEkO+fyz5Cd9c5bJTWG7jEQCdo/gOt4WZjhqP86Fn+j
 cJpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798283340; x=1798888140;
 h=mime-version:content-transfer-encoding:content-type:date:message-id
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LmG97eWY7O7s5MLEkcYfUJwVU1YhPRmBGVR7Z8nbUdA=;
 b=OI35DrZ0emL9/1IqIe2HJdMRc1cmnY+5rBzC41zEJmzCqTXJzYabUPKmJis3boikHn
 Z5lxraEL1C/siecTLYf+hotL5gWA0CWgtUGZjjoiWRtne8fyz53Oh8IXmpIAKqUDWHwX
 hoKjUnnoqrPh//VNtUIREJ+/VxyG+FxNidzSzJjfwL1dKNgJEg9hDSGarosHfh6yf7D2
 eBM0KTI6U8aboZ20g6Abua9N8/E7MOwmyI3V9Ux1r14h6CvoTIFvQZvIIgCnsI4AoBWy
 PAvzFZuhKWjil6KmJN08gYUspkCkA+IM0kmx+rht0VcjnROlJ1wpRA1pISH7BjhMTLBT
 Z2+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGY/uO00mDXvH/Wx3F4q3U3HvyHbHNYR+dpnsBdd8+1bbL710o0s4pJYs0l/n34NGrkmbD2qOS/Ww8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE5Lsz18Fi7hqAzwNicOf971R4ZhaAfAq1ECU+V0DaWxHFMX7zv
 3Hmw3630ZR0SRYHvEBWnQw5CCTuh93D2G8WR+mKj5NpvIwED7zEUiPDv
X-Gm-Gg: AZFdTZfeFB21ohDRuixzmRTgH6vhMPH1dmPJLjVLFFrB7pwSWBkxsWNsOcFRzDxDjH/
 lee0kGaWxLiz3NaI1pVyget20K+Nroacdg1/HmGUdg+Ut+pOLKmEM5v602TvIYyHoFc0IhX0MD3
 kLd6x2VhsPv5muq30pLjBqKOXnGxd5xirsr0Qt+pG84s32IqW08q9SA+SsaJiAo6/1kNXSk5uwH
 ZQIj4LUa9FXf825M9VyD/pgqD9vDase2yflXjqEJ1ra07lLMwVgQ4TnJPcHWNGD0xAZaPYteugX
 gl9iB41Pj1XUVVTKzvQunjnLXKlOGKpoFYrOAroRm6Kpi7xw/8Zt+dX896oAwswEViRQageS7Lm
 ocj9AqVr96aYbT0fBSGL0FMe/czmU1d6ZGUp3rAjq0BUPd0n0D+bqTveBG/PYGh0sIo2T+qFKbP
 w1jCFG2BSuDK2FRDslXqThWMGf8xUJudnK/EMZbzcIPOWR33bbc/mdqL13zyaImdvimkwusjSNI
 obfjPt/0cvGFURBYX2oD8SatFPSC0PiQksqpX7iYfX7UeJZ0f5nJhG+n8ZWFMLP4fXm3g6119Za
 G8GSPmZW0WJOIvLohKoyj7ImSUZGvVuhRqddrx75FHEACZ4Tew5gLDbn4kBiS83AVyu/eQQlKz3
 V7H3KA9+oyLTfAfbeeY4Z2IXUEJFQLWApCECMeaGGyumRmLRF0P+ZboT/SP5HtGOehjHOViFBPY
 J24qCABsYspCrJiXXgsIl0yFkGm4Ko7Jqw2MkxoDxLVrF0jIQhG9ZuAGxWGNGSsxtWtj+MYabj7
 Vj/QQPYUZlb/++MhKGoeaqAjdqzrLmtD6d+
X-Received: by 2002:a05:6000:29da:b0:4ef:5ee8:7581 with SMTP id
 ffacd0b85a97d-4eff7c29bdfmr19214546f8f.23.1798283340048; 
 Sat, 26 Dec 2026 03:09:00 -0800 (PST)
Received: from [127.0.1.1] (156-17.hsh01.cust.lightningfibre.net.uk.
 [212.221.156.17]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1420635cfsm21171424f8f.29.2026.12.26.03.08.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 03:08:59 -0800 (PST)
From: Sheridan Hutchinson <sheridan.ph.hutchinson@gmail.com>
To: rodrigo.vivi@intel.com, uma.shankar@intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, ville.syrjala@linux.intel.com
Subject: Re: [RFC PATCH] drm/i915/dp: Use an exact link M/N for the dotclock
In-Reply-To: <20261223230251.259-1-sheridan.ph.hutchinson@gmail.com>
References: <20261223230251.259-1-sheridan.ph.hutchinson@gmail.com>
Message-ID: <179828331454.192.8117969525365380660@gmail.com>
Date: Sat, 26 Dec 2026 11:08:34 +0000
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Following the Sashiko review, I think v1 changes link N on too many
outputs. In particular, the constant-N quirk doesn't identify all the
sinks affected by the earlier attempt to reduce M/N.

I tested a narrower version on my Tiger Lake NUC11, on 7.4-rc4 with
the local LibreELEC patches. It uses the existing board and converter
checks in that tree. I haven't tested this revision on drm-tip yet.

I replaced the 74250 kHz test with a CTA mode match and a check of
the requested clock against the frame timings. At 1280x720p23.976
(VIC 60), I measured 59340.660 kHz against a target of 59340.659 kHz.
V1 would program 59341 kHz.

For uncompressed 8b/10b SST without FEC, I calculated data M from the
same ratio as link M/N, rounding up at the final step. At 2160p23.976
(24 bpp, four lanes at HBR), data M went from 6913680 to 6913688
with data N at 8388608. Link M/N stayed at 576100/524251. I saw no
FIFO underruns in testing. I haven't established that the old data
ratio caused an underrun.

I also reproduced the firmware readout example. The local version
leaves intel_dotclock_calculate() alone and checks the programmed
link and data ratios before correcting fractional clock readout.
It skips PCH encoders and audio-disabled configurations, and keeps
matching inherited fixed-N timings during takeover. Changing audio
configuration can still require a modeset.

For v2, would a first implementation limited to the tested onboard
DP-to-HDMI path be useful? On this machine (Intel CM11EBV58W, port E)
i915_display_info reports an HDMI branch, an empty ID and HW/SW 0.0.
I can't yet establish a reliable PS185 match from that. Would you
consider a board and port match, or prefer to wait for evidence
covering more converters before changing the fixed-N policy?

I used OpenAI Codex to help with the revision, tests and this reply.

Thanks,
Sheridan

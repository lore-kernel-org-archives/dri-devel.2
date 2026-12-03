Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BF4606AC0B
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=o8bXpzvc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC1B911285C;
	Thu,  3 Dec 2026 12:14:54 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04395112856
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:14:48 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso7469675e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 04:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1796300086; x=1796904886; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=etxnZuiEUR6HYqW0NpyNCJQyyjkgDK0wlNF6kM5+DU0=;
 b=o8bXpzvcGhpNKclwOJ2V4+u1M+G76Tlj/1kinKqYraUZfTjN1UCQNvZgllrqN+V7qp
 SY3R8UzvZt/KwyBKkaK3p3+CvZ19MSEbGtPxPgLOVgOeUpe6BpzXe1vhh1n2ez5VmDGw
 ZKcxeS9gzEGGtvNIdfzLXg8MJfEvNlSuL14GdzlsVEQ3I+4UQwsISy3EDxUt8X1mvqyA
 NTdu0Dx/1AuzbbFAwUHTc8mbz3qlRSsRixI3mCVPs2vfSxaCgBJ2+ezUp1V1TZZ54qUz
 TWELC44TRp0hZD4xkNn7VW8+Dyv8WhQTjc1UZ2UgFsfbsPTSmOPlUY+tss9pvUA0eLRP
 PumQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796300086; x=1796904886;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=etxnZuiEUR6HYqW0NpyNCJQyyjkgDK0wlNF6kM5+DU0=;
 b=FOQ7At90iCdNYpcIlMp4+asz7U1Ri8BLJBe1ojIz+1v4nwzprwh8vLXtbNihk7OaGq
 66uZI1tJ4L0VFyYbTpx2DyHn1rV4PIFgYaNoiUg3bjMnyn6gBMx7TxOyGfD67kDCihvr
 dYW16XNlLJda1vNuYssgEeoaUrvjZ61mq48ne6Mhl2JACMmh7tLCIMHaJbFo6Hq2oyqF
 /EsfiuMx97pWG30ztS8QYcFoVCK9z+AT5JXU3wy7UelHdLHzY+Iuqsqr5kgiUxbx54yo
 Q13pgZAvCHEVANcpjE88lBOFhEXxjpd0eSdZ5F66Yjni7jCAgVpj31Djf8DisJvwQ9dj
 HNUg==
X-Forwarded-Encrypted: i=1;
 AL+hErG9usMMErUS/ePO62AvArPHdDcn+WfI53SWPztc8LBn0+x4MNZMiSznwQa8BEL3CSfUDldutJ0HJww=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/hjwOsy84J2buiuBogk2hequ6hDl6Ilq84YD6/pr9wd2F1mdFI
 HBauFXFS81ZG46/8uVQCk3+zCKPOPjarxrAUnHc/XPL/s4hMJOzOVtUSDzfstJFRNjw=
X-Gm-Gg: AZFdTZeEM81AG0ww1EI9PQ+ZH/7W7x+irDoDcbHEkSzF63eWZDNgOE6mLRtHQBR780f
 A4z+u/53m/OlGj+UkVyPaALfk2w/Djrdc51WQE119GDHi8ZcJVNvnU0FD5E17irbOUSuk9h0MxT
 eDTBDbLx4MrcsCbmsxS599FvB/VXieaWIWlLuha0w36r020///un8kNA75AAmZa2XzIEG33IVs7
 1rUNRxL28U4/tRsRD6O96X97ygZ/vvpyaEx1dLog2I/qt2WmXJ3klfe7ZY2WHA3w/EqBReLAfcd
 OPSioDQg9RETe3ZF+LgK8/S6AajK+OezO5fHLCFQwSxvxLAKsu1InAzsNqRNpIYKt3zkzvCw36D
 58Db5kLmr0d4yZH5azmfpSfoyjcM3cXcePmHlr9Bq4jNEr0fgPMiI/ia5zB/cBxuptbIj+vGqsW
 PeAU4bC5k1rqIkZP8B4nk9meTnKzBMNb6HZO6Q46xoXghiwra3gWoG984PZlYh2gfWzOQiAlpZW
 g6DDeG5/McpzRU2o49xCU9pqKaNgfrdDnIqH0AtDgN2XLprGBvVMni+3zUdfLiJN2qQUxcfhLrq
 ZgKH0SqMlqodNWdoco/VXP3b3UWkpFF20lbZjeVYIIJANQ==
X-Received: by 2002:a05:600c:8287:b0:4bb:ab2c:67f7 with SMTP id
 5b1f17b1804b1-4bbe1973d03mr34523945e9.8.1796300085802; 
 Thu, 03 Dec 2026 04:14:45 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb90660cb4sm1184522705e9.2.2026.12.03.04.14.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 04:14:45 -0800 (PST)
Message-ID: <4dc56c38-5038-443e-bbdb-c39475bf41cf@ursulin.net>
Date: Thu, 3 Dec 2026 12:14:44 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at insertion
 time
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Xianzhong Li <xianzhong.li@nxp.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
 <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
 <287283e4-261b-4ebb-92a5-14d5d2a2b443@ursulin.net>
 <20261203103833.0f99048a@fedora1.home> <20261203111718.76144d52@fedora1.home>
 <PA1PR04MB12199827939B2E9933752769C924B2@PA1PR04MB12199.eurprd04.prod.outlook.com>
 <20261203130502.3956873e@fedora1.home>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261203130502.3956873e@fedora1.home>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03/12/2026 12:05, Boris Brezillon wrote:
> On Thu, 3 Dec 2026 10:38:54 +0000
> Xianzhong Li <xianzhong.li@nxp.com> wrote:
> 
>> Hi Boris,
>>
>> I finished patch v4 patch verification with glmark2 on NXP i.MX952(GPU: Mali-G310-V2@1GHz, CPU: 4xA55@1.7GHz),
>> There is 7.33% improvement with patch v4, a little better than patch v1 and v2, see per-scene improvement as below
>>
>> TOTAL: [1591,1596,1593.50] -> [1708,1712,1710.25], +7.33%
>> [build] use-vbo=false: [1512,1544,1528.00] -> [1497,1523,1510.00], -1.18%
>> [build] use-vbo=true: [2797,2818,2807.50] -> [2877,2945,2909.25], +3.62%
>> [texture] nearest: [2813,2835,2824.00] -> [2907,2966,2941.75], +4.17%
>> [texture] linear: [2794,2798,2796.00] -> [2905,2972,2947.00], +5.40%
>> [texture] mipmap: [2848,2860,2854.00] -> [2931,3032,2977.50], +4.33%
>> [shading] gouraud: [2131,2138,2134.50] -> [2416,2431,2423.00], +13.52%
>> [shading] blinn-phong-inf: [1939,1941,1940.00] -> [2209,2211,2210.00], +13.92%
>> [shading] phong: [1497,1502,1499.50] -> [1671,1676,1674.00], +11.64%
>> [shading] cel: [1355,1358,1356.50] -> [1496,1501,1499.50], +10.54%
>> [bump] high-poly: [873,874,873.50] -> [936,938,937.25], +7.30%
>> [bump] normals: [2914,2950,2932.00] -> [3021,3084,3057.25], +4.27%
>> [bump] height: [2773,2843,2808.00] -> [2880,2906,2893.25], +3.04%
>> [effect2d] 3x3: [1115,1116,1115.50] -> [1214,1220,1217.75], +9.17%
>> [effect2d] 5x5: [418,419,418.50] -> [433,434,433.75], +3.64%
>> [pulsar]: [2392,2425,2408.50] -> [2507,2540,2521.00], +4.67%
>> [desktop] blur: [326,326,326.00] -> [423,425,424.00], +30.06%
>> [desktop] shadow: [1067,1073,1070.00] -> [1189,1219,1203.00], +12.43%
>> [buffer] map (non-interleave): [204,208,206.00] -> [205,207,206.00], +0.00%
>> [buffer] subdata (non-interleave): [202,206,204.00] -> [207,208,207.25], +1.59%
>> [buffer] map (interleave): [324,330,327.00] -> [321,323,322.50], -1.38%
>> [ideas]: [577,580,578.50] -> [559,563,560.75], -3.07%
>> [jellyfish]: [760,760,760.00] -> [800,807,804.50], +5.86%
>> [terrain]: [56,57,56.50] -> [58,61,60.25], +6.64%
>> [shadow]: [1169,1175,1172.00] -> [1387,1395,1391.75], +18.75%
>> [refract]: [163,163,163.00] -> [174,177,176.00], +7.98%
>> [conditionals] 0/0: [2678,2702,2690.00] -> [2788,2863,2829.75], +5.20%
>> [conditionals] 5/0: [1934,1934,1934.00] -> [2194,2201,2197.25], +13.61%
>> [conditionals] 0/5: [2679,2705,2692.00] -> [2799,2842,2819.75], +4.75%
>> [function] low: [2384,2387,2385.50] -> [2565,2596,2578.75], +8.10%
>> [function] medium: [1501,1502,1501.50] -> [1669,1677,1674.25], +11.51%
>> [loop] fragment-loop=false: [2351,2355,2353.00] -> [2558,2573,2565.75], +9.04%
>> [loop] fragment-uniform=false: [2354,2359,2356.50] -> [2553,2576,2562.00], +8.72%
>> [loop] fragment-uniform=true: [1562,1562,1562.00] -> [1746,1752,1749.50], +12.00%
>>
> 
> After a few more runs on my side, I can say that scenes with relatively
> high scores are just too erratic to be a useful comparison point
> (significant diffs between runs on the same setup). The most
> interesting ones are probably the ones with lower FPS (terrain, refract,
> ...), and on some of those, I can definitely see an improvement
> (terrain, for instance, seems to get a 40+% boost on my rk3588 setup).
> I've also run gfxbench(gl_manhattan), and got a reproducible 6-ish %
> improvement there. So yeah, I confirm the container unwrapping is
> helping some GL workloads, and for those which are not helped, I
> couldn't spot a diff above the usual noise we see between runs.

I am glad to hear this! Might be the smaller the CPU the bigger the gain.

Do you know if the above benchamrks see a reduction in number of deps 
after unwrapping, or it is about dma-fence-array/chain signalling 
overheads? AFAIR at least the chain is quite bad in this respect, at 
least in the pathological case when fences signal one by one with large 
enough gaps.

Regards,

Tvrtko

